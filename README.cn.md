# TAFFISH 参数描述库

[English](README.md)

本库按 TAFFISH App 的确切发行版关联参数描述（`interface.cwl`）与审核记录（`review.json`）。[根目录的有效清单](catalog.json)只列已启用的条目，**目前为空**。下面的 ZIP 用于开发联调，不是正式参数库，也不是可安装的 App。

## 用测试包联调

[下载测试 ZIP](tests/fixtures/interface-catalog-fixture.zip) · [SHA-256](tests/fixtures/interface-catalog-fixture.zip.sha256) · [独立测试锚点](tests/fixtures/release-anchor.json)

ZIP 共 1,991 字节，包含一份清单，以及虚构 App `fixture-tool 1.0.0-r1` 的参数描述和审核记录。锚点有意留在包外，供读取端独立核对规范仓库、App 名、包装命令、完整版本和来源提交。样例中的审核和提交号都是模拟值。要重复测试同一份 ZIP，请使用带完整提交 SHA 的 raw 地址，而不是 `main`。

在仓库根目录用 Python 3.11 或更新版本运行：

```sh
python3 -B scripts/validate_catalog.py
python3 -B scripts/validate_catalog.py tests/fixtures/snapshot --anchors tests/fixtures/release-anchor.json
python3 -B -m unittest discover -s tests -p test_catalog.py
```

第一项应读到 0 个有效条目，第二项应读到 1 个测试条目。[清单格式](schema/catalog-v1.schema.json)说明字段含义。这些检查核对元数据与原文字节，不安装或运行 App，也不代表 TAFFISH Core 已接入此库。

## 许可

本次提交中的自有代码、清单格式、文档和合成测试样例采用 [Apache-2.0](LICENSE)。第三方软件、描述文件和证据材料的许可不因收录而改变。
