#!/usr/bin/env python3
"""Read-only local catalog integrity check. No scanning, fetching or CWL execution."""

import argparse
import hashlib
import json
import re
import stat
import sys
from datetime import date
from pathlib import Path


class CatalogError(ValueError):
    pass


def require(condition, message):
    if not condition:
        raise CatalogError(message)


def decode(raw, label):
    def pairs(items):
        obj = {}
        for key, value in items:
            require(key not in obj, f"{label}: duplicate JSON key {key!r}")
            obj[key] = value
        return obj

    def bad_number(token):
        raise CatalogError(f"{label}: invalid JSON number {token!r}")

    try:
        return json.loads(raw.decode("utf-8"), object_pairs_hook=pairs, parse_constant=bad_number)
    except (UnicodeError, json.JSONDecodeError, RecursionError) as e:
        raise CatalogError(f"{label}: invalid UTF-8 JSON: {e}") from e


def read_member(root, rel):
    """The caller supplies a private, stable snapshot; reject even in-tree symlinks."""
    require(isinstance(rel, str) and "\\" not in rel and "\x00" not in rel, f"unsafe path {rel!r}")
    path = root
    parts = rel.split("/")
    try:
        for i, part in enumerate(parts):
            require(part not in ("", ".", ".."), f"unsafe path {rel!r}")
            path = path / part
            mode = path.lstat().st_mode
            require(not stat.S_ISLNK(mode), f"symlink in path {rel!r}")
            if i + 1 < len(parts):
                require(stat.S_ISDIR(mode), f"expected directory in {rel!r}")
            else:
                require(stat.S_ISREG(mode), f"expected regular file {rel!r}")
        return path.read_bytes()
    except OSError as e:
        raise CatalogError(f"unreadable snapshot path {rel!r}: {e.strerror}") from e


SCHEMA = decode((Path(__file__).resolve().parents[1] / "schema/catalog-v1.schema.json").read_bytes(), "schema")
IDENTITY = ("repository", "app", "version_id", "command")
TYPES = {"object": dict, "array": list, "string": str, "integer": int}


def check_shape(value, rule, at):
    """Enforce the small vocabulary actually used in our trusted v1 schema, offline."""
    if "$ref" in rule:
        ref = rule["$ref"]
        assert ref.startswith("#/$defs/") and set(rule) == {"$ref"}
        return check_shape(value, SCHEMA["$defs"][ref.split("/")[-1]], at)
    assert set(rule) <= {"$schema", "$defs", "title", "description", "type", "const", "pattern",
                         "additionalProperties", "properties", "required", "items", "minimum"}
    typ = rule["type"]
    require(type(value) is TYPES[typ], f"{at}: expected {typ}")
    if "const" in rule:
        require(value == rule["const"], f"{at}: unsupported value {value!r}")
    if typ == "string" and "pattern" in rule:
        require(re.fullmatch(rule["pattern"], value), f"{at}: invalid syntax")
    elif typ == "integer" and "minimum" in rule:
        require(value >= rule["minimum"], f"{at}: below minimum")
    elif typ == "array":
        for i, item in enumerate(value):
            check_shape(item, rule["items"], f"{at}[{i}]")
    elif typ == "object":
        assert rule["additionalProperties"] is False
        missing = set(rule["required"]) - value.keys()
        extra = value.keys() - rule["properties"].keys()
        require(not missing and not extra, f"{at}: missing {sorted(missing)!r}; unexpected {sorted(extra)!r}")
        for k, item in value.items():
            check_shape(item, rule["properties"][k], f"{at}.{k}")


def source_anchors(records):
    # Caller supplies the independent release metadata and the App's actual
    # directory relative to repos/apps/. Placement is separate from identity.
    expected = {}
    props = SCHEMA["$defs"]["entry"]["properties"]
    for a in records:
        require(type(a) is dict and set(a) == {*IDENTITY, "source", "hub_path"},
                "invalid independent release anchor: expected release identity, source and hub_path")
        for k in (*IDENTITY, "source"):
            check_shape(a[k], props[k], f"anchor.{k}")
        check_shape(a["hub_path"], SCHEMA["$defs"]["hub_path"], "anchor.hub_path")
        require(a["hub_path"].rsplit("/", 1)[-1] == a["app"],
                "no independent release anchor for app: hub_path must end in the App directory")
        key = tuple(a[k] for k in IDENTITY[:3])
        value = (a["command"], a["source"]["commit"], a["hub_path"])
        require(key not in expected or expected[key] == value, f"conflicting independent anchors: {key!r}")
        expected[key] = value
    return expected


def check_cwl(doc, e):
    # Only the catalog's identity envelope. The Core author checker owns profile semantics.
    require(type(doc) is dict, "interface: expected object")
    require(doc.get("cwlVersion") == "v1.2" and type(doc.get("$namespaces")) is dict
            and doc["$namespaces"].get("taffish") == "https://taffish.com/ns/cwl#", "interface: CWL version/namespace")
    require(doc.get("taffish:status") == "ready", "interface status: not ready")
    require(doc.get("taffish:profile") == e["profile"], "interface profile mismatch")
    require(type(doc.get("taffish:revision")) is int and doc["taffish:revision"] == e["description_revision"],
            "interface description revision mismatch")
    require(doc.get("taffish:app") == {"repository": e["repository"], "name": e["app"],
            "version": e["version_id"], "command": e["command"]}, "interface App identity mismatch")
    procs = doc.get("$graph", [doc])
    require(type(procs) is list and procs, "interface: missing processes")
    if "$graph" in doc:
        require("class" not in doc, "interface: ambiguous single/packed layout")
    ids = set()
    for p in procs:
        require(type(p) is dict and p.get("class") == "CommandLineTool", "interface: expected CommandLineTool")
        fragment = p.get("id")
        require(isinstance(fragment, str) and fragment.startswith("#") and len(fragment) > 1
                and fragment not in ids, "interface: missing or duplicate process id")
        ids.add(fragment)
        require(all(type(p.get(k)) in (dict, list) for k in ("inputs", "outputs")),
                "interface: missing process inputs/outputs")
        cmd = p.get("baseCommand")
        require(type(cmd) is list and cmd and all(isinstance(token, str) and token for token in cmd)
                and cmd[0] == e["command"], "interface baseCommand mismatch")


def read_manifest(root, manifest, *, candidate):
    raw = read_member(root, manifest)
    if candidate:
        effective = root / "catalog.json"
        require(manifest != "catalog.json" and not (effective.exists() and (root / manifest).samefile(effective)),
                "candidate mode cannot be used on the effective catalog.json")
    data = decode(raw, manifest)
    check_shape(data, SCHEMA, "catalog")
    return data["entries"]


def validate_entries(root, entries, *, anchors, candidate, previous=None):
    known = source_anchors(anchors)
    seen = set()
    history = {}
    for old in previous or ():
        key = (*[old[k] for k in IDENTITY], old["source"]["commit"], old["description_revision"])
        digest = old["interface"]["sha256"]
        require(key not in history or history[key] == digest, "conflicting prior bytes for description revision")
        history[key] = digest
    for i, e in enumerate(entries):
        ident = tuple(e[k] for k in IDENTITY)
        commit = e["source"]["commit"]
        label = f"entries[{i}] {ident[1]} {ident[2]}"
        require(ident[:3] in known, f"{label}: no independent release anchor for repository/app/version_id")
        command, release_commit, hub_path = known[ident[:3]]
        require(command == ident[3], f"{label}: command conflict with release anchor")
        require(commit == release_commit, f"{label}: source.commit conflict with release anchor")
        require(ident not in seen, f"{label}: duplicate App identity; one effective revision per snapshot")
        seen.add(ident)
        rev = e["description_revision"]
        key = (*ident, commit, rev)
        require(key not in history or history[key] == e["interface"]["sha256"],
                f"{label}: same description revision has different bytes")
        directory = f'entries/{hub_path}/{e["version_id"]}/rev-{rev}'
        for k, name in (("interface", "interface.cwl"), ("review", "review.json")):
            rel = e[k]["path"]
            require(rel == f"{directory}/{name}",
                    f"{label}: {k} path does not match independent hub_path, version or revision")
            raw = read_member(root, rel)
            if k == "interface":
                require(len(raw) == e[k]["bytes"], f"{label}: interface byte count mismatch")
            require(hashlib.sha256(raw).hexdigest() == e[k]["sha256"], f"{label}: {k} SHA-256 mismatch")
            obj = decode(raw, rel)
            if k == "interface":
                check_cwl(obj, e)
            else:
                require(type(obj) is dict and obj.get("authoring_standard") == "1.0", f"{label}: review standard")
                require(obj.get("interface_sha256") == e["interface"]["sha256"], f"{label}: review for other bytes")
                identity = {k: v for k, v in e.items() if k not in ("review", "interface")}
                reviewed = obj.get("identity")
                require(isinstance(reviewed, dict) and type(reviewed.get("description_revision")) is int
                        and reviewed == identity, f"{label}: review identity mismatch")
                require(obj.get("status") in ("pending", "approved"), f"{label}: unknown review status")
                require(obj.get("redistribution") in ("pending", "cleared"), f"{label}: unknown redistribution status")
                if obj["status"] == "approved":
                    a = obj.get("approval")
                    require(type(a) is dict and all(isinstance(a.get(k), str) and a[k].strip()
                            for k in ("reviewer", "date", "evidence")), f"{label}: missing approval record")
                    try:
                        require(date.fromisoformat(a["date"]).isoformat() == a["date"], f"{label}: approval date")
                    except ValueError as exc:
                        raise CatalogError(f"{label}: invalid approval date") from exc
                if not candidate:
                    require(obj["status"] == "approved", f"{label}: pending review")
                    require(obj["redistribution"] == "cleared", f"{label}: redistribution not cleared")
    return entries


def validate_snapshot(root, *, manifest="catalog.json", anchors=(), candidate=False, previous=None):
    root = Path(root)
    entries = read_manifest(root, manifest, candidate=candidate)
    return validate_entries(root, entries, anchors=anchors, candidate=candidate, previous=previous)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path, nargs="?", default=Path(__file__).resolve().parents[1])
    parser.add_argument("--anchors", type=Path, help="independent release record(s) with Hub-relative hub_path")
    parser.add_argument("--history-root", action="append", type=Path, default=[], metavar="DIR",
                        help="previous trusted effective snapshot; repeat oldest to newest for all known history")
    parser.add_argument("--candidate-manifest", metavar="RELATIVE_PATH", help="explicit draft manifest, check only")
    args = parser.parse_args()
    try:
        anchors = decode(args.anchors.read_bytes(), "anchors") if args.anchors else []
        if type(anchors) is dict:
            anchors = [anchors]
        require(type(anchors) is list, "expected release anchor array")
        history = []
        for historical in args.history_root:
            history.extend(validate_snapshot(historical, anchors=anchors, previous=history))
        items = validate_snapshot(args.root, manifest=args.candidate_manifest or "catalog.json",
                                  candidate=args.candidate_manifest is not None, anchors=anchors, previous=history)
    except (CatalogError, OSError) as e:
        print(f"REJECT: {e}", file=sys.stderr)
        return 1
    scope = "candidate only" if args.candidate_manifest is not None else "effective catalog"
    print(f"OK: {scope}; {len(items)} entries (manifest, identity and byte integrity)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
