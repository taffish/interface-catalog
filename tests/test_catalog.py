"""Offline Hub draft vectors. The two local directories stand in for a catalog
source and a consumer cache. The generation labels belong to this test only.
"""
import copy
import hashlib
import json
import os
from pathlib import Path
import shutil
import socket
import sys
import tempfile
import unittest
from unittest.mock import patch

FIXTURES = Path(__file__).resolve().parent / "fixtures"
sys.path.insert(0, str(FIXTURES.parents[1] / "scripts"))
from validate_catalog import CatalogError, validate_snapshot


def read(path):
    return json.loads(path.read_bytes())


def write(path, obj):
    path.write_text(json.dumps(obj, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def refresh_hashes(snapshot, entry):
    cwl = snapshot / entry["interface"]["path"]
    review_path = snapshot / entry["review"]["path"]
    entry["interface"].update(sha256=digest(cwl), bytes=cwl.stat().st_size)
    review = read(review_path)
    review["interface_sha256"] = entry["interface"]["sha256"]
    review["identity"] = {k: v for k, v in entry.items() if k not in ("interface", "review")}
    write(review_path, review)
    entry["review"]["sha256"] = digest(review_path)


class LocalCacheFixture:
    """Fixture for whole-generation selection and exact local lookup only."""

    def __init__(self, directory, anchors):
        self.directory = directory
        self.pointer = directory / "current"
        self.anchors = anchors
        # This single-process fixture remembers every accepted generation in this run.
        self.accepted = []
        directory.mkdir()

    def current(self):
        return self.directory / self.pointer.read_text(encoding="utf-8")

    def activate(self, source, generation):
        # Work on a private copy, so replacing the source cannot change active data.
        with tempfile.TemporaryDirectory(dir=self.directory) as tmp:
            stage = Path(tmp) / "staged"
            shutil.copytree(source, stage, symlinks=True)
            checked = validate_snapshot(stage, anchors=self.anchors, previous=self.accepted)
            stage.rename(self.directory / generation)
        next_pointer = self.directory / "next"
        next_pointer.write_text(generation, encoding="utf-8")
        os.replace(next_pointer, self.pointer)
        self.accepted.extend(checked)

    def lookup(self, installed):
        if not self.pointer.exists():
            return "not-synced", None
        snapshot = self.current()
        entries = validate_snapshot(snapshot, anchors=self.anchors)
        fields = ("repository", "app", "version_id", "command", "source")
        for entry in entries:
            if all(installed.get(key) == entry[key] for key in fields):
                return "catalog", (snapshot / entry["interface"]["path"]).read_bytes()
        return "not-listed", None


class CatalogVectors(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.tmp = Path(tmp.name)
        self.source = self.tmp / "source"
        shutil.copytree(FIXTURES / "snapshot", self.source)
        self.manifest = self.source / "catalog.json"
        self.doc = read(self.manifest)
        self.entry = self.doc["entries"][0]
        self.anchor = read(FIXTURES / "release-anchor.json")
        self.anchors = [self.anchor]
        self.cwl = self.source / self.entry["interface"]["path"]
        self.review = self.source / self.entry["review"]["path"]

    def validate(self, **kwargs):
        return validate_snapshot(self.source, anchors=self.anchors, **kwargs)

    def test_minimal_snapshot(self):
        self.assertEqual(self.validate(), [self.entry])
        self.assertEqual(digest(self.cwl), self.entry["interface"]["sha256"])

    def test_nested_family_from_release_anchor(self):
        old = self.anchor["hub_path"]
        nested = "bio/flows/fixture-family/fixture-tool"
        entries = self.source / "entries"
        target = entries / nested
        target.parent.mkdir(parents=True)
        (entries / old).rename(target)
        for field in ("interface", "review"):
            self.entry[field]["path"] = self.entry[field]["path"].replace(old, nested)
        write(self.manifest, self.doc)
        self.anchors = [{**self.anchor, "hub_path": nested}]
        self.assertEqual(self.validate(), [self.entry])

    def test_wrong_hierarchy_rejected_even_with_identical_bytes(self):
        original = self.anchor["hub_path"]
        for hub_path in ("fixture-tool", "bio/flows/fixture-tool", "bio/tools/other-tool"):
            with self.subTest(hub_path=hub_path):
                changed = copy.deepcopy(self.doc)
                for field in ("interface", "review"):
                    asset = changed["entries"][0][field]
                    new_path = asset["path"].replace(original, hub_path)
                    target = self.source / new_path
                    target.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copyfile(self.source / asset["path"], target)
                    asset["path"] = new_path
                write(self.manifest, changed)
                with self.assertRaisesRegex(CatalogError, "path"):
                    self.validate()

    def test_review_cannot_come_from_a_neighboring_family(self):
        new_path = self.entry["review"]["path"].replace("bio/tools/", "bio/tools/fixture-family/")
        target = self.source / new_path
        target.parent.mkdir(parents=True)
        shutil.copyfile(self.review, target)
        self.entry["review"]["path"] = new_path
        write(self.manifest, self.doc)
        with self.assertRaisesRegex(CatalogError, "review.path|review path"):
            self.validate()

    def test_release_anchor_requires_safe_hub_path(self):
        # No payload paths are opened; this tests the independent anchor itself.
        write(self.manifest, {"schema_version": 1, "entries": []})
        for invalid in (None, "/bio/tools/fixture-tool", "bio/../tools/fixture-tool",
                        "bio/./tools/fixture-tool", "bio//tools/fixture-tool",
                        r"bio\tools\fixture-tool", "bio/tools/other-tool"):
            with self.subTest(hub_path=invalid):
                anchor = dict(self.anchor)
                if invalid is None:
                    del anchor["hub_path"]
                else:
                    anchor["hub_path"] = invalid
                with self.assertRaisesRegex(CatalogError, "anchor|hub_path"):
                    validate_snapshot(self.source, anchors=[anchor])

    def test_conflicting_hierarchy_anchors(self):
        other = {**self.anchor, "hub_path": "bio/flows/fixture-tool"}
        with self.assertRaisesRegex(CatalogError, "conflicting independent anchors"):
            validate_snapshot(self.source, anchors=[self.anchor, other])

    def test_unlisted_directory_is_ignored(self):
        write(self.manifest, {"schema_version": 1, "entries": []})
        self.assertTrue(self.cwl.is_file())
        self.assertEqual(self.validate(), [])
        cache = LocalCacheFixture(self.tmp / "fixture-cache", self.anchors)
        cache.activate(self.source, "empty-generation")
        self.assertEqual(cache.lookup(self.anchor), ("not-listed", None))

    def test_sources_disagree(self):
        # The installation anchor lives outside the snapshot being verified.
        for key, wrong in (
            ("version_id", "1.0.0-r2"), ("app", "different"),
            ("command", "taf-other"), ("repository", "https://github.com/fork/fixture-tool"),
            ("source", {"commit": "2b" * 20}),
        ):
            with self.subTest(key=key):
                reason = {"command": "command conflict", "source": "source.commit conflict"}.get(
                    key, "no independent release anchor"
                )
                anchor = {**self.anchor, key: wrong}
                if key == "app":
                    anchor["hub_path"] = "bio/tools/" + wrong
                with self.assertRaisesRegex(CatalogError, reason):
                    validate_snapshot(self.source, anchors=[anchor])

    def test_unverified_anchor_kind_is_rejected(self):
        self.entry["source"]["archive_sha256"] = "0a" * 32
        write(self.manifest, self.doc)
        with self.assertRaisesRegex(CatalogError, r"unexpected.*archive_sha256"):
            self.validate()

    def test_duplicate_json_keys(self):
        # The two keys become equal only after JSON string decoding.
        self.manifest.write_bytes(br'{"schema_version":1,"schema_\u0076ersion":1,"entries":[]}')
        with self.assertRaisesRegex(CatalogError, r"duplicate JSON key"):
            self.validate()

    def test_duplicate_identity(self):
        self.doc["entries"].append(copy.deepcopy(self.entry))
        write(self.manifest, self.doc)
        with self.assertRaisesRegex(CatalogError, r"(?i)duplicate|identity|ambiguous"):
            self.validate()

    def test_two_active_revisions_of_one_release(self):
        second = copy.deepcopy(self.entry)
        second["description_revision"] = 2
        for key in ("interface", "review"):
            second[key]["path"] = second[key]["path"].replace("/rev-1/", "/rev-2/")
        new_cwl = self.source / second["interface"]["path"]
        shutil.copytree(self.cwl.parent, new_cwl.parent)
        write(new_cwl, {**read(new_cwl), "taffish:revision": 2})
        refresh_hashes(self.source, second)
        self.doc["entries"] = [second]
        write(self.manifest, self.doc)
        self.assertEqual(self.validate(), [second])
        self.doc["entries"].append(self.entry)
        write(self.manifest, self.doc)
        with self.assertRaisesRegex(CatalogError, r"(?i)duplicate|identity|ambiguous"):
            self.validate()

    def test_byte_length(self):
        self.entry["interface"]["bytes"] += 1
        write(self.manifest, self.doc)
        with self.assertRaisesRegex(CatalogError, "byte count"):
            self.validate()

    def test_same_size_content_changes(self):
        for path in (self.cwl, self.review):
            original = path.read_bytes()
            with self.subTest(file=path.name):
                path.write_bytes(original.replace(b" ", b"\t", 1))
                self.assertEqual(path.stat().st_size, len(original))
                with self.assertRaisesRegex(CatalogError, "SHA-256 mismatch"):
                    self.validate()
            path.write_bytes(original)

    def test_missing_body(self):
        self.cwl.unlink()
        with self.assertRaises(CatalogError):
            self.validate()

    def test_paths_cannot_escape(self):
        outside = self.tmp / "outside.cwl"
        shutil.copyfile(self.cwl, outside)
        for unsafe in ("../outside.cwl", str(outside)):
            with self.subTest(path=unsafe):
                self.entry["interface"]["path"] = unsafe
                write(self.manifest, self.doc)
                with self.assertRaisesRegex(CatalogError, r"(?i)path|canonical|expected|entry"):
                    self.validate()

    def test_symlink_outside_with_matching_hash(self):
        outside = self.tmp / "outside.json"
        self.review.rename(outside)
        self.review.symlink_to(outside)
        with self.assertRaisesRegex(CatalogError, r"(?i)path|link|outside|escape|regular"):
            self.validate()

    def test_cwl_internal_identity(self):
        original = read(self.cwl)
        for key, value in (("taffish:revision", 2), ("taffish:status", "template"),
                           ("taffish:profile", "help-v1-draft999"), ("baseCommand", ["taf-other"])):
            with self.subTest(field=key):
                write(self.cwl, {**original, key: value})
                refresh_hashes(self.source, self.entry)
                write(self.manifest, self.doc)
                with self.assertRaises(CatalogError):
                    self.validate()

    def test_malformed_base_command(self):
        original = read(self.cwl)
        for command in ("taf-fixture-tool", ["taf-fixture-tool", 3]):
            with self.subTest(command=command):
                write(self.cwl, {**original, "baseCommand": command})
                refresh_hashes(self.source, self.entry)
                write(self.manifest, self.doc)
                with self.assertRaisesRegex(CatalogError, "baseCommand"):
                    self.validate()

    def test_pending_review_and_redistribution(self):
        draft = self.source / "candidate-test.json"
        original = read(self.review)
        for key in ("status", "redistribution"):
            with self.subTest(field=key):
                write(self.review, {**original, key: "pending"})
                self.entry["review"]["sha256"] = digest(self.review)
                write(self.manifest, self.doc)
                write(draft, self.doc)
                with self.assertRaises(CatalogError):
                    self.validate()
                with self.assertRaises(CatalogError):
                    self.validate(candidate=True)
                self.assertEqual(self.validate(candidate=True, manifest=draft.name), [self.entry])

    def test_approval_must_record_who_when_and_evidence(self):
        original = read(self.review)
        good = original["approval"]
        for key, wrong in (
            ("missing approval", None), ("reviewer", ""), ("evidence", " "),
            ("date", "yesterday"), ("date", "2026-02-30"),
        ):
            with self.subTest(key=key, wrong=wrong):
                review = dict(original)
                if key == "missing approval":
                    del review["approval"]
                else:
                    review["approval"] = {**good, key: wrong}
                write(self.review, review)
                self.entry["review"]["sha256"] = digest(self.review)
                write(self.manifest, self.doc)
                with self.assertRaisesRegex(CatalogError, "approval"):
                    self.validate()

    def test_review_identity_conflicts_despite_identical_cwl(self):
        original = read(self.review)
        for key, wrong in (
            ("source", {"commit": "2b" * 20}), ("command", "taf-other"),
            ("description_revision", 2),
        ):
            with self.subTest(key=key):
                review = {**original, "identity": {**original["identity"], key: wrong}}
                write(self.review, review)
                self.entry["review"]["sha256"] = digest(self.review)
                write(self.manifest, self.doc)
                with self.assertRaisesRegex(CatalogError, r"review.*identity"):
                    self.validate()

    def test_cannot_carry_approval_to_changed_bytes(self):
        self.cwl.write_bytes(self.cwl.read_bytes() + b"\n")
        self.entry["interface"].update(sha256=digest(self.cwl), bytes=self.cwl.stat().st_size)
        write(self.manifest, self.doc)
        with self.assertRaises(CatalogError):
            self.validate()

    def test_same_revision_different_bytes(self):
        prior = self.validate()
        self.cwl.write_bytes(self.cwl.read_bytes() + b"\n")
        refresh_hashes(self.source, self.entry)
        write(self.manifest, self.doc)
        with self.assertRaisesRegex(CatalogError, r"(?i)revision|immutable|conflict"):
            self.validate(previous=prior)

    def test_revision_conflict_after_an_intervening_empty_generation(self):
        cache = LocalCacheFixture(self.tmp / "fixture-cache", self.anchors)
        cache.activate(self.source, "generation-one")
        write(self.manifest, {"schema_version": 1, "entries": []})
        cache.activate(self.source, "generation-two")
        self.cwl.write_bytes(self.cwl.read_bytes() + b"\n")
        refresh_hashes(self.source, self.entry)
        write(self.manifest, self.doc)
        self.assertEqual(self.validate(), [self.entry])  # Individually consistent snapshot.
        with self.assertRaisesRegex(CatalogError, r"same description revision has different bytes"):
            cache.activate(self.source, "generation-three")
        self.assertEqual(cache.current().name, "generation-two")
        self.assertEqual(cache.lookup(self.anchor), ("not-listed", None))

    def test_offline_lookup_at_exact_release_only(self):
        original = self.cwl.read_bytes()
        cache = LocalCacheFixture(self.tmp / "fixture-cache", self.anchors)
        with patch.object(socket, "socket", side_effect=AssertionError("socket use in offline fixture")):
            self.assertEqual(cache.lookup(self.anchor), ("not-synced", None))
            cache.activate(self.source, "generation-one")
            shutil.rmtree(self.source)
            installed = {k: value for k, value in self.anchor.items() if k != "hub_path"}
            self.assertEqual(cache.lookup(installed), ("catalog", original))
            for key, wrong in (
                ("repository", "https://example.invalid/fixture-lab/fixture-tool"),
                ("repository", "https://github.com/fork/fixture-tool"),
                ("app", "other"), ("version_id", "1.0.0-r2"), ("version_id", "1.0.0"),
                ("command", "taf-other"), ("source", {"commit": "ee" * 20}), ("source", {}),
            ):
                with self.subTest(key=key, wrong=wrong):
                    self.assertEqual(cache.lookup({**installed, key: wrong}), ("not-listed", None))

    def test_first_bad_generation_remains_unsynced_and_can_retry(self):
        cache = LocalCacheFixture(self.tmp / "fixture-cache", self.anchors)
        original = self.cwl.read_bytes()
        self.cwl.unlink()
        with self.assertRaisesRegex(CatalogError, "unreadable snapshot path"):
            cache.activate(self.source, "generation-one")
        self.assertEqual(cache.lookup(self.anchor), ("not-synced", None))
        self.cwl.write_bytes(original)
        cache.activate(self.source, "generation-one")
        self.assertEqual(cache.lookup(self.anchor), ("catalog", original))

    def test_second_bad_entry_keeps_previous_generation(self):
        # The first good entry alone must never be activated as a partial update.
        cache = LocalCacheFixture(self.tmp / "fixture-cache", self.anchors)
        original = self.cwl.read_bytes()
        cache.activate(self.source, "generation-one")

        extra = copy.deepcopy(self.entry)
        extra["version_id"] = "1.0.0-r2"
        extra["source"]["commit"] = "2b" * 20
        for field in ("interface", "review"):
            extra[field]["path"] = extra[field]["path"].replace("1.0.0-r1", "1.0.0-r2")
        second = self.source / extra["interface"]["path"]
        second.parent.mkdir(parents=True)
        cw = read(self.cwl)
        cw["taffish:app"]["version"] = extra["version_id"]
        write(second, cw)
        shutil.copyfile(self.review, self.source / extra["review"]["path"])
        refresh_hashes(self.source, extra)
        self.doc["entries"].append(extra)
        write(self.manifest, self.doc)
        self.anchors.append({**self.anchor, "version_id": extra["version_id"], "source": extra["source"]})
        self.assertEqual(len(self.validate()), 2)
        second.write_bytes(second.read_bytes().replace(b" ", b"\t", 1))

        with self.assertRaisesRegex(CatalogError, "SHA-256 mismatch"):
            cache.activate(self.source, "generation-two")
        self.assertEqual(cache.current().name, "generation-one")
        self.assertEqual(cache.lookup(self.anchor), ("catalog", original))
        self.assertEqual(cache.lookup(self.anchors[1]), ("not-listed", None))
