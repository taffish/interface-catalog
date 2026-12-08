# TAFFISH Interface Catalog

[简体中文](README.cn.md)

This catalog associates a TAFFISH App release with its parameter description (`interface.cwl`) and review record (`review.json`). The [root catalog](catalog.json) lists enabled entries only. **It is currently empty.** The ZIP below is for integration tests; it is not a production catalog or an installable App.

## Test a consumer

[Download the test ZIP](tests/fixtures/interface-catalog-fixture.zip) · [SHA-256](tests/fixtures/interface-catalog-fixture.zip.sha256) · [Independent test anchor](tests/fixtures/release-anchor.json)

The 1,991-byte ZIP contains a catalog and two files for the fictional `fixture-tool 1.0.0-r1`. The anchor is intentionally outside the ZIP: use it to check the repository, App name, wrapper command, exact version and source commit. The sample review and commit are synthetic. For reproducible download tests, use a raw URL pinned to a full commit SHA rather than `main`.

From a checkout with Python 3.11 or later:

```sh
python3 -B scripts/validate_catalog.py
python3 -B scripts/validate_catalog.py tests/fixtures/snapshot --anchors tests/fixtures/release-anchor.json
python3 -B -m unittest discover -s tests -p test_catalog.py
```

The first check expects zero enabled entries; the second expects one test entry. The [schema](schema/catalog-v1.schema.json) describes the catalog format. These checks verify metadata and bytes; they do not install or run an App or enable catalog downloads in TAFFISH Core.

## License

The original catalog code, schema, documentation and synthetic fixtures in this commit are licensed under [Apache-2.0](LICENSE). This does not change the license of any third-party software, descriptor or evidence.
