# TAFFISH Interface Catalog

[简体中文](README.cn.md) · [Catalog](catalog.json) · [JSON Schema](schema/catalog-v2.schema.json)

This repository publishes English `help-v1` descriptions for specific [TAFFISH](https://github.com/taffish/taffish) App releases. A description can supply missing help or revise the help for an existing package without changing the App or its image.

## Find a description

1. Resolve `main` to a full **catalog commit**. Read `catalog.json` and both referenced files at that same commit. Only listed entries are active. An empty `entries` array is valid: this catalog offers no descriptions at that commit. An App may still ship its own.
2. Match the canonical `repository`, `app`, complete `version_id` (including `-rN`) and wrapper `command`. Check `source.commit` against the **App release commit**. Never borrow another release's description.
3. Check the raw byte count and SHA-256 for **each** file before parsing it. Read the review for the scope of the checks, limitations and attribution. Missing or corrupt files are verification failures, not evidence that the App lacks help.

## Layout and identity

Each listed App release has one active description revision. Paths are repository-relative:

```text
entries/<App path>/<version_id>/rev-<description_revision>/
├── interface.cwl
└── review.json
```

The App path follows the Hub hierarchy, including any family directories, and ends in the App name. The two files must be in the same revision directory. The catalog schema version (`2`), interface profile (`help-v1`), package release (`-rN`) and description revision are independent.

`interface.cwl` is a self-contained CWL v1.2 document encoded as UTF-8 JSON. Its profile, `ready` status, English base language, App identity and positive integer revision must agree with the catalog. `ready` alone is not approval. The public review covers that exact release and descriptor digest. Published revisions are immutable; changes require a new revision. Compare revisions only within the same profile and release, including any bundled description.

The schema checks the manifest shape. Identity, path agreement, digests, approval and actual behavior require separate verification. This is a data repository, not an installer or an execution service.

## License

TAFFISH-authored material is licensed under [Apache-2.0](LICENSE). Attribution: TAFFISH contributors. Third-party material retains its original terms.
