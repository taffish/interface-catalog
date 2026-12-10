"""Validate fixed Git locations; selecting a host/transport belongs to the consumer.

This module performs no network access, Git commands, extraction, or activation.
"""
from datetime import date
import hashlib
import re


ARCHIVE = "interface-catalog.zip"
ANCHORS = "app-source-anchors.json"
GENERATION = r"[0-9]{4}-[0-9]{2}-[0-9]{2}\.[1-9][0-9]*"
MAX_PART_BYTES = 8 * 1024 * 1024
MAX_PARTS = 64


def require(ok, message):
    if not ok:
        raise ValueError(message)


def keys(value, required, optional=()):
    require(type(value) is dict and set(required) <= value.keys() <= set(required) | set(optional),
            "missing or unexpected fields in release descriptor")


def valid_int(value, maximum=None):
    return type(value) is int and value > 0 and (maximum is None or value <= maximum)


def valid_hex(value, digits):
    return type(value) is str and re.fullmatch(r"[0-9a-f]{%d}" % digits, value)


def generation(value):
    require(type(value) is str and re.fullmatch(GENERATION, value), "invalid release generation")
    date.fromisoformat(value.split(".", 1)[0])
    return value


def location(source, filename):
    keys(source, ("commit", "path"))
    require(valid_hex(source["commit"], 40), "expected a full lowercase commit ID")
    path = source["path"]
    match = (re.fullmatch("releases/(" + GENERATION + ")/" + re.escape(filename), path)
             if type(path) is str else None)
    require(match, "expected an exact repository-relative release path")
    generation(match[1])
    return source["commit"], path


def release_locations(snapshot, manifest_commit):
    """Return (archive, anchors, optional parts table), each a (commit, path) or None."""
    keys(snapshot, ("generation", "apps", "app_versions", "catalog_sha256", "archive",
                    "app_source_anchors"), ("locations_version",))
    require(valid_hex(manifest_commit, 40), "invalid manifest commit")
    folder = "releases/" + generation(snapshot["generation"]) + "/"
    archive, anchors = snapshot["archive"], snapshot["app_source_anchors"]
    zip_fields = ("filename", "bytes", "sha256", "members")
    anchor_fields = ("filename", "sha256")
    explicit = "locations_version" in snapshot
    if explicit:
        require(type(snapshot["locations_version"]) is int and snapshot["locations_version"] == 1,
                "unknown locations version")
    keys(archive, (*zip_fields, "source") if explicit else zip_fields,
         ("parts",) if explicit else ())
    keys(anchors, (*anchor_fields, "source") if explicit else anchor_fields)
    require(archive["filename"] == ARCHIVE and anchors["filename"] == ANCHORS
            and valid_int(archive["bytes"]) and valid_hex(archive["sha256"], 64)
            and valid_hex(anchors["sha256"], 64), "invalid archive or anchors")
    if not explicit:
        return (manifest_commit, folder + ARCHIVE), (manifest_commit, folder + ANCHORS), None
    zip_loc = location(archive["source"], ARCHIVE)
    anchors_loc = location(anchors["source"], ANCHORS)
    asset_dir = zip_loc[1].rsplit("/", 1)[0]
    require(anchors_loc == (zip_loc[0], asset_dir + "/" + ANCHORS),
            "archive and anchors must share commit and directory")
    parts_loc = None
    if "parts" in archive:
        parts = archive["parts"]
        keys(parts, ("source", "bytes", "sha256", "part_bytes", "count"))
        parts_loc = location(parts["source"], ARCHIVE + ".parts")
        require(parts_loc[1] == asset_dir + "/" + ARCHIVE + ".parts",
                "parts table must share the archive directory")
        size, count = parts["part_bytes"], parts["count"]
        require(valid_int(parts["bytes"], 16384) and valid_hex(parts["sha256"], 64)
                and valid_int(size, MAX_PART_BYTES) and valid_int(count, MAX_PARTS)
                and count == (archive["bytes"] + size - 1) // size,
                "invalid part sizes, count or table digest")
    return zip_loc, anchors_loc, parts_loc


def verified_part_rows(archive, table):
    """Return (relative sibling name, expected size, SHA-256) in assembly order.

    Call after release_locations: the count, chunk size, and table extent are bounded.
    """
    parts = archive["parts"]
    require(len(table) == parts["bytes"] and hashlib.sha256(table).hexdigest() == parts["sha256"],
            "parts table size or SHA-256 mismatch")
    lines = table.split(b"\n")
    count, size = parts["count"], parts["part_bytes"]
    require(len(lines) == count + 1 and lines[-1] == b"", "incomplete parts table")
    rows = []
    for i, line in enumerate(lines[:-1]):
        suffix = chr(97 + i // 26) + chr(97 + i % 26)
        name = ARCHIVE + ".part-" + suffix
        match = re.fullmatch(rb"([0-9a-f]{64})  " + re.escape(name.encode("ascii")), line)
        require(match is not None, "noncanonical or out-of-order part row")
        rows.append((name, min(size, archive["bytes"] - i * size), match[1].decode("ascii")))
    return rows


def verify_parts(archive, table, fetch_sibling):
    """Verify parts and their concatenation without decompressing or retaining the ZIP.

    fetch_sibling(name, expected_size) is bound to the validated parts commit and
    directory. Consumers must enforce the size cap while reading each blob.
    """
    whole = hashlib.sha256()
    for name, size, digest in verified_part_rows(archive, table):
        raw = fetch_sibling(name, size)
        require(len(raw) == size and hashlib.sha256(raw).hexdigest() == digest,
                "part size or SHA-256 mismatch: " + name)
        whole.update(raw)
    require(whole.hexdigest() == archive["sha256"], "reassembled archive digest mismatch")
