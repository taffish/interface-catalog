"""Check the discovery pointer offline against *committed* release bytes, not HEAD."""
import hashlib
import io
from datetime import date
from pathlib import Path
import subprocess
import sys
import unittest
import zipfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
from validate_catalog import CatalogError, check_shape, decode, read_member

SCHEMA = decode(read_member(ROOT, "schema/latest-v1.schema.json"), "latest schema")


def git(*args):
    return subprocess.check_output(["git", "--no-replace-objects", *args], cwd=ROOT)


def sha256(raw):
    return hashlib.sha256(raw).hexdigest()


class LatestPointer(unittest.TestCase):
    def setUp(self):
        self.pointer = decode(read_member(ROOT, "latest.json"), "latest.json")

    def test_pinned_release(self):
        check_shape(self.pointer, SCHEMA, "latest.json")
        commit, releases, generation, name = self.pointer["manifest_url"].split("/")[-4:]
        date.fromisoformat(generation.split(".", 1)[0])  # reject impossible calendar dates
        folder = f"{releases}/{generation}/"
        path = folder + name
        git("merge-base", "--is-ancestor", commit, "HEAD")
        # An ordinary later commit is not a new release, even if it has the same files.
        introduced = git("log", "-1", "--no-show-signature", "--format=%H",
                         "--diff-filter=A", commit, "--", path)
        self.assertEqual(introduced.decode().strip(), commit)

        def blob(path):
            return git("cat-file", "blob", f"{commit}:{path}")

        raw = blob(path)
        self.assertEqual(sha256(raw), self.pointer["manifest_sha256"])
        snapshot = decode(raw, path)
        self.assertEqual(snapshot["generation"], generation)
        archive = snapshot["archive"]
        self.assertEqual(archive["filename"], "interface-catalog.zip")
        data = blob(folder + archive["filename"])
        self.assertEqual(len(data), archive["bytes"])
        self.assertEqual(sha256(data), archive["sha256"])
        anchors = snapshot["app_source_anchors"]
        self.assertEqual(anchors["filename"], "app-source-anchors.json")
        self.assertEqual(sha256(blob(folder + anchors["filename"])), anchors["sha256"])

        with zipfile.ZipFile(io.BytesIO(data)) as zf:
            catalog = zf.read("catalog.json")
            self.assertEqual(sha256(catalog), snapshot["catalog_sha256"])
            entries = decode(catalog, "catalog.json")["entries"]
            names = ["catalog.json"]
            for entry in entries:
                names.extend([entry["interface"]["path"], entry["review"]["path"]])
            self.assertEqual(len(set(names)), len(names))
            self.assertCountEqual(zf.namelist(), names)
            self.assertEqual(len(names), archive["members"])
            self.assertEqual(len(entries), snapshot["app_versions"])
            self.assertEqual(len({entry["app"] for entry in entries}), snapshot["apps"])

    def test_reject_mutable_and_untrusted_urls(self):
        url = self.pointer["manifest_url"]
        commit = url.split("/")[-4]
        for bad in (url.replace(commit, "main"), url.replace(commit, "v1.0"),
                    url.replace("githubusercontent.com", "example.org"),
                    url.replace("/taffish/", "/other/"), url + "?raw=true"):
            with self.subTest(bad=bad), self.assertRaises(CatalogError):
                check_shape(dict(self.pointer, manifest_url=bad), SCHEMA, "latest")

    def test_reject_wrong_shape(self):
        for bad in (dict(self.pointer, schema_version=True), dict(self.pointer, schema_version=2),
                    dict(self.pointer, manifest_sha256="unverified"), dict(self.pointer, tag="main"),
                    {k: v for k, v in self.pointer.items() if k != "manifest_sha256"}):
            with self.subTest(bad=bad), self.assertRaises(CatalogError):
                check_shape(bad, SCHEMA, "latest")


if __name__ == "__main__":
    unittest.main()
