# TAFFISH Interface Catalog

[简体中文](README.cn.md)

This catalog associates each listed TAFFISH App release with one parameter description (`interface.cwl`) and its public review (`review.json`). Match the exact App, wrapper version (including `-rN`) and source commit in the [catalog](catalog.json). A description revision is not a new App release.

## Download the catalog

[Download the 2026-12-10.3 ZIP](releases/2026-12-10.3/interface-catalog.zip) · [SHA-256](releases/2026-12-10.3/interface-catalog.zip.sha256) · [Contents and scope](releases/2026-12-10.3/snapshot.json)

This snapshot covers 115 Apps and 231 App versions. Downloads for the [225-version snapshot](releases/2026-12-10.2/interface-catalog.zip) and the [99-version snapshot](releases/2026-12-10.1/interface-catalog.zip) remain available. All previously published descriptions and reviews are byte-for-byte unchanged.

The ZIP contains the catalog and the two files it references for each enabled version. It contains no App software, images or test data. Each review records the declared coverage and limits of the checks. These entries received AI-assisted review and static checks; an independent human first-use walkthrough was waived, not performed. Publishing this snapshot on GitHub does not enable automatic downloads in the TAFFISH CLI or change the App Index.

To verify a checkout, use this [set of App source anchors](releases/2026-12-10.3/app-source-anchors.json), rebuilt from the App Index and the corresponding release tags. For independent verification, compare these records with a trusted App Index and release sources. To pin a download, use a full commit SHA in place of `main`.

## Test a consumer

[Download the test ZIP](tests/fixtures/interface-catalog-fixture.zip) · [SHA-256](tests/fixtures/interface-catalog-fixture.zip.sha256) · [Independent test anchor](tests/fixtures/release-anchor.json)

The 1,991-byte ZIP contains a catalog and two files for the fictional `fixture-tool 1.0.0-r1`. The anchor is intentionally outside the ZIP: use it to check the repository, App name, wrapper command, exact version and source commit. The sample review and commit are synthetic. For reproducible download tests, use a raw URL pinned to a full commit SHA rather than `main`.

From a checkout with Python 3.11 or later:

```sh
python3 -B scripts/validate_catalog.py --anchors releases/2026-12-10.3/app-source-anchors.json
python3 -B scripts/validate_catalog.py tests/fixtures/snapshot --anchors tests/fixtures/release-anchor.json
python3 -B -m unittest discover -s tests -p test_catalog.py
```

The first check validates the published catalog; the second expects one synthetic test entry. See the [schema](schema/catalog-v1.schema.json). These checks validate metadata and bytes; they do not install or run an App.

## License

TAFFISH-authored catalog code, schema, documentation, descriptions, public reviews and fixtures are licensed under [Apache-2.0](LICENSE); attribution: **TAFFISH contributors**. Third-party material retains its own terms. Each published review includes the license texts and attributions applicable to its entry, including in the offline ZIP.
