"""Offline Git-blob regression for the transport-only .4 release and its predecessors."""
from copy import deepcopy
from functools import lru_cache
from hashlib import sha256
from pathlib import Path
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
from release_locations import ANCHORS, ARCHIVE, MAX_PART_BYTES, release_locations, verify_parts
from validate_catalog import decode

ASSETS = "fad73c0fc603b841c0967561cdb5507f93052656"
SPLIT = "415f2aacf18ace997b336ea9254fff5a8b3fe908"
OLD, NEW = "releases/2026-12-10.3", "releases/2026-12-10.4"


@lru_cache(maxsize=20)
def blob(commit, path):
    return subprocess.check_output(
        ["git", "--no-replace-objects", "cat-file", "blob", f"{commit}:{path}"], cwd=ROOT)


def read_parts(name, _size):
    return blob(SPLIT, OLD + "/" + name)


class TransportRevision(unittest.TestCase):
    def setUp(self):
        self.old = decode(blob(ASSETS, OLD + "/snapshot.json"), OLD)
        self.new = decode((ROOT / NEW / "snapshot.json").read_bytes(), NEW)

    def test_release_only_adds_locations_and_reuses_the_actual_bytes(self):
        copy = deepcopy(self.new)
        self.assertEqual(copy.pop("locations_version"), 1)
        self.assertEqual(copy["generation"], "2026-12-10.4")
        copy["generation"] = self.old["generation"]
        del copy["archive"]["source"], copy["app_source_anchors"]["source"], copy["archive"]["parts"]
        self.assertEqual(copy, self.old)
        self.assertEqual({p.name for p in (ROOT / NEW).iterdir()}, {"snapshot.json"})
        z, a, p = release_locations(self.new, SPLIT)
        self.assertEqual(z, (ASSETS, OLD + "/" + ARCHIVE))
        self.assertEqual(a, (ASSETS, OLD + "/" + ANCHORS))
        self.assertEqual(p, (SPLIT, OLD + "/" + ARCHIVE + ".parts"))
        archive = self.new["archive"]
        self.assertEqual((len(blob(*z)), sha256(blob(*z)).hexdigest()), (archive["bytes"], archive["sha256"]))
        self.assertEqual(sha256(blob(*a)).hexdigest(), self.new["app_source_anchors"]["sha256"])
        commit, folder = p[0], p[1].rsplit("/", 1)[0]
        def sibling(name, size):
            return blob(commit, folder + "/" + name)
        verify_parts(archive, blob(*p), sibling)
        self.assertEqual(b"".join(sibling(ARCHIVE + ".part-" + x, None) for x in ("aa", "ab", "ac")), blob(*z))

    def test_without_parts_whole_archive_still_resolves(self):
        del self.new["archive"]["parts"]
        z, a, p = release_locations(self.new, SPLIT)
        self.assertIsNone(p)
        self.assertEqual(sha256(blob(*z)).hexdigest(), self.new["archive"]["sha256"])
        self.assertEqual(sha256(blob(*a)).hexdigest(), self.new["app_source_anchors"]["sha256"])

    def test_all_three_legacy_manifests_resolve_at_their_original_commit(self):
        for number in (1, 2, 3):
            folder = f"releases/2026-12-10.{number}"
            path = folder + "/snapshot.json"
            release = subprocess.check_output(["git", "--no-replace-objects", "log", "-1",
                                               "--format=%H", "--diff-filter=A", ASSETS, "--", path],
                                              cwd=ROOT, text=True).strip()
            raw = blob(release, path)
            self.assertEqual((ROOT / path).read_bytes(), raw)
            doc = decode(raw, path)
            z, a, p = release_locations(doc, release)
            self.assertEqual((z, a, p), ((release, folder + "/" + ARCHIVE), (release, folder + "/" + ANCHORS), None))
            self.assertEqual(sha256(blob(*z)).hexdigest(), doc["archive"]["sha256"])
            self.assertEqual(sha256(blob(*a)).hexdigest(), doc["app_source_anchors"]["sha256"])

    def test_bad_location_or_version_cannot_downgrade_to_legacy(self):
        src = self.new["archive"]["source"]
        for bad in ({"commit": "main"}, {"commit": ASSETS.upper()}, {"commit": "abc"},
                    {"url": "https://example.invalid"}, {"path": "/" + src["path"]},
                    {"path": OLD + "/../" + ARCHIVE}, {"path": OLD + "/%2e%2e/" + ARCHIVE},
                    {"path": src["path"] + "?raw=true"}, {"path": OLD + "/" + ANCHORS},
                    {"path": "releases/2026-02-30.1/" + ARCHIVE}):
            doc = deepcopy(self.new)
            doc["archive"]["source"].update(bad)
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                release_locations(doc, SPLIT)
        for field in ("archive", "app_source_anchors"):
            doc = deepcopy(self.new)
            del doc[field]["source"]
            with self.subTest(field=field), self.assertRaises(ValueError):
                release_locations(doc, SPLIT)
        for invalid in (True, 2, None):
            with self.subTest(version=invalid), self.assertRaises(ValueError):
                release_locations(dict(self.new, locations_version=invalid), SPLIT)
        doc = dict(self.new)
        del doc["locations_version"]
        with self.assertRaises(ValueError):
            release_locations(doc, SPLIT)
        for invalid in ({"downloads": {}}, {"downloads_version": 1}):
            with self.assertRaises(ValueError):
                release_locations(dict(self.old, **invalid), ASSETS)

    def test_mismatching_sources_part_metadata_and_bounds(self):
        for field, change in (("anchors", {"commit": SPLIT}),
                              ("anchors", {"path": NEW + "/" + ANCHORS}),
                              ("parts", {"path": NEW + "/" + ARCHIVE + ".parts"})):
            doc = deepcopy(self.new)
            asset = doc["app_source_anchors"] if field == "anchors" else doc["archive"]["parts"]
            asset["source"].update(change)
            with self.subTest(field=field, change=change), self.assertRaises(ValueError):
                release_locations(doc, SPLIT)
        for key, value in (("part_bytes", MAX_PART_BYTES + 1), ("part_bytes", 0), ("count", True),
                           ("count", 2), ("count", 65), ("bytes", 0), ("bytes", 16385),
                           ("sha256", "bad"), ("url", "https://example.invalid")):
            doc = deepcopy(self.new)
            doc["archive"]["parts"][key] = value
            with self.subTest(key=key, value=value), self.assertRaises(ValueError):
                release_locations(doc, SPLIT)
        small = deepcopy(self.new)
        small["archive"].update(bytes=5)
        small["archive"]["parts"].update(part_bytes=2, count=3)
        self.assertIsNotNone(release_locations(small, SPLIT)[2])

    def test_missing_swapped_duplicate_truncated_or_tampered_parts_rejected(self):
        archive = self.new["archive"]
        sidecar = blob(SPLIT, OLD + "/" + ARCHIVE + ".parts")
        with self.assertRaisesRegex(ValueError, "table size or SHA"):
            verify_parts(archive, sidecar[:-1], read_parts)
        aa, ab, ac = sidecar.splitlines(keepends=True)
        for table in (aa + ac, ab + aa + ac, aa + aa + ac,
                      aa.replace(b".part-aa", b"/secret-file") + ab + ac):
            doc = deepcopy(archive)
            doc["parts"].update(bytes=len(table), sha256=sha256(table).hexdigest())
            with self.subTest(table=table), self.assertRaises(ValueError):
                verify_parts(doc, table, read_parts)
        for data in (b"", blob(SPLIT, OLD + "/" + ARCHIVE + ".part-ab")):
            def changed(name, size):
                return data if name.endswith(".part-aa") else read_parts(name, size)
            with self.assertRaisesRegex(ValueError, "part size or SHA"):
                verify_parts(archive, sidecar, changed)
        with self.assertRaisesRegex(ValueError, "reassembled archive"):
            verify_parts(dict(archive, sha256="0" * 64), sidecar, read_parts)


if __name__ == "__main__":
    unittest.main()
