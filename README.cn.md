# TAFFISH 参数描述库

[English](README.md)

本库为收录的每个 TAFFISH App 发行版提供一份参数描述（`interface.cwl`）和一份公开审核记录（`review.json`）。请在[有效清单](catalog.json)中匹配 App、完整包装版本（含 `-rN`）及源码提交。描述修订不是 App 新版本。

## 下载参数库

[下载 2026-12-10.3 整包 ZIP](releases/2026-12-10.3/interface-catalog.zip) · [SHA-256](releases/2026-12-10.3/interface-catalog.zip.sha256) · [收录数量和范围](releases/2026-12-10.3/snapshot.json)

本快照收录 115 个 App、231 个包装版本。[上一代（225 版）](releases/2026-12-10.2/interface-catalog.zip)与[首代（99 版）](releases/2026-12-10.1/interface-catalog.zip)均可单独下载。已发布的描述和审核件逐字节不变。

ZIP 里只有总清单及每个已启用版本的两份文件，没有 App 程序、镜像或测试数据。各版审核记录列出已描述的范围和验证边界。这些条目经过 AI 辅助审阅和静态检查；本批免独立真人首次使用走查，未将其记为已完成。在 GitHub 发布参数库，不代表当前 TAFFISH 客户端已开启自动下载，也不改变 App Index。

校验仓库副本时可使用[本批 App 来源锚点](releases/2026-12-10.3/app-source-anchors.json)，它们由 App Index 和各仓库固定发行标签重建。独立验真时请对照可信 App Index 与发行源码；需要固定下载地址时，用完整提交 SHA 代替 `main`。

### 程序如何发现最新快照

从 `main` 读取 [`latest.json`](latest.json) 即可发现正式快照。[v1 格式](schema/latest-v1.schema.json)只有 `schema_version`、`manifest_url` 和 `manifest_sha256`。按该固定 URL 取得发布清单，先核对**清单原文字节**的 SHA-256，再读取其中的代号、ZIP 位置、字节数和 ZIP 自身的 SHA-256。不要从 `main` 下载 ZIP。

发布分两步：先将新一代不可变快照加入 `releases/<代号>/`，再更新 `latest.json`，指向首次加入该代清单的完整提交。普通提交不更新指针。该入口只公布正式快照，不会自动推进生产 App Index 的指针。

### 整包与可选分片

[2026-12-10.4 发布清单](releases/2026-12-10.4/snapshot.json) 引用的是 **2026-12-10.3 的同一个 ZIP**。它描述文件，不指定下载站点；没有更新 App 或修改参数描述。

- **取整包：** `locations_version: 1` 用 `archive.source` 和 `app_source_anchors.source` 标明 ZIP 和来源锚点。每个位置由完整 Git 提交和本仓库内的相对路径组成。取这两份文件，核对摘要、ZIP 字节数、包内清单及其引用的成员即可；不需要分片表或镜像。没有位置字段的旧清单仍从清单所在提交和目录读取文件。
- **按分片取（可选）：** `archive.parts.source` 指向分片校验表，可以晚于整包提交。先按 `archive.parts.bytes` 和 `sha256` 核验表本身，再读取每行的小写 SHA-256、两个空格及从 `interface-catalog.zip.part-aa` 起连续编号的文件名。从表所在的固定提交、同一目录取片，逐片验摘要和长度。总片数为 `count`；除末片外每片恰为 `part_bytes`（最多 8 MiB），末片取剩余字节。按顺序拼接后，仍以**整包的字节数和 SHA-256**为准。
- **站点由客户端配置选择**，不写进这份清单或 App Index。读取清单和资源时保留提交及仓库内路径。失败时不静默换站，也不覆盖本地已验证的旧包。

## 用测试包联调

[下载测试 ZIP](tests/fixtures/interface-catalog-fixture.zip) · [SHA-256](tests/fixtures/interface-catalog-fixture.zip.sha256) · [独立测试锚点](tests/fixtures/release-anchor.json)

ZIP 共 1,991 字节，包含一份清单，以及虚构 App `fixture-tool 1.0.0-r1` 的参数描述和审核记录。锚点有意留在包外，供读取端独立核对规范仓库、App 名、包装命令、完整版本和来源提交。样例中的审核和提交号都是模拟值。要重复测试同一份 ZIP，请使用带完整提交 SHA 的 raw 地址，而不是 `main`。

在仓库根目录用 Python 3.11 或更新版本运行：

```sh
python3 -B scripts/validate_catalog.py --anchors releases/2026-12-10.3/app-source-anchors.json
python3 -B scripts/validate_catalog.py tests/fixtures/snapshot --anchors tests/fixtures/release-anchor.json
python3 -B -m unittest discover -s tests
```

第一项校验正式清单，第二项应读到一个合成测试条目。字段含义见[清单格式](schema/catalog-v1.schema.json)。发现入口测试需要含固定发行提交及其历史的 Git 仓库副本；它离线读取该提交的文件内容，不安装或运行 App。

## 许可

TAFFISH 原创的库代码、清单格式、文档、参数描述、公开审核记录和测试样例采用 [Apache-2.0](LICENSE)，署名 **TAFFISH contributors**。第三方材料保留原许可；每个公开审核件随附适用的许可全文和署名，离线 ZIP 中同样可查。
