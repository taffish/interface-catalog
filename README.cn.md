# TAFFISH Interface Catalog

[English](README.md) · [正式清单](catalog.json) · [JSON Schema](schema/catalog-v2.schema.json)

本库为 [TAFFISH](https://github.com/taffish/taffish) App 的具体发行版提供英文 `help-v1` 用法描述。可为旧版补齐帮助，也可修订已有描述，无须改动 App 或重新构建镜像。

## 查找一份描述

1. 优先使用来源指定的完整**参数库提交号**，或先将 `main` 解析为固定提交。在同一提交下读取 `catalog.json` 和清单引用的文件。只有清单所列条目生效。`entries` 为空是有效状态，App 仍可能随包提供描述。
2. 精确匹配规范仓库 `repository`、包名 `app`、含 `-rN` 的完整包装版本 `version_id` 和包装命令 `command`。用 **App 发行提交号**核对 `source.commit`，不借用其他版本的描述。
3. 按需下载本修订的 `archive.path`，解压前校验其 `bytes` 和 `sha256`。解析前，再按 `interface` 和 `review` 分别核对两个成员的原始字节数及 SHA-256。也可以直接读取原件。公开审核记录说明验证范围、局限与署名。文件缺失或损坏属于校验失败，不表示 App 没有帮助。

## 目录和版本

每个已收录的 App 发行版只启用一个描述修订。路径相对于本仓库根目录：

```text
entries/<App 路径>/<version_id>/rev-<description_revision>/
├── interface.cwl
├── review.json
└── interface.zip
```

App 路径沿用 Hub 的分类层级，保留适用的家族目录，以 App 名称结尾。三个文件须在同一修订目录内。清单结构版本（`2`）、描述协议（`help-v1`）、包装修订（`-rN`）和描述修订各自独立。

`archive` 只分发这一修订（ZIP，最大 8 MiB）。根目录依次放两个普通文件 `interface.cwl`、`review.json`（各最大 32 MiB），逐字节与原件一致。发布端使用 DEFLATE、固定时间戳与权限，无额外文件、加密或注释。读取端按大小上限只取这两个成员，无须下载整库，也不依赖标签或 Release。

`interface.cwl` 是以 UTF-8 JSON 编写的自包含 CWL v1.2 文档，须核对协议、`ready` 状态、英文原文、App 身份和正整数描述修订。`ready` 本身不代表获准分发。公开审核记录对应同一发行版和描述摘要。已发布的修订不可改写，内容有变须另发新修订。仅在相同协议和同一完整发行版内比较修订号，随包描述也计入比较。

Schema 用于检查清单结构。身份、路径一致性、文件摘要、分发批准和实际行为须分别核实。本仓库提供数据，不负责安装或执行 App。

## 许可

TAFFISH 原创内容采用 [Apache-2.0](LICENSE)，署名为 TAFFISH contributors。第三方材料沿用各自的许可条款。
