{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "repository": "https://github.com/taffish/amrfinderplus",
    "name": "amrfinderplus",
    "version": "4.2.7-r1",
    "command": "taf-amrfinderplus"
  },
  "taffish:revision": 3,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "partial",
  "taffish:entryBasis": "Only the host package-version query is represented. Resource provenance and interpretation of an existing report are reading notes, not additional commands. Native analysis, workflows and resource management are not described here.",
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Check the installed package identity",
      "doc": "Read the identity printed by the installed TAFFISH launcher. Check that its version line says 4.2.7-r1; do not treat an alias or the upstream version alone as the packaged release. No data or reference collection is opened.\n\nFor an existing AMRFinderPlus report, keep the software/package identity and the reference-data release in separate fields. The latter belongs to the original run's provenance; do not infer it from the package version, the report filename or today's installed resources.\n\nUse the header that belongs to the report: the identifier columns can differ. Protein id or Contig id identifies the reported input record when present; Element symbol is an annotation and Method describes how that annotation was assigned. A missing identifier is not a measured negative, nor does an annotation establish phenotype.\n\nThe notes about existing reports are for reading only. This command does not open a report, test an installation's reference files or produce an analysis.",
      "taffish:textRevision": 1,
      "taffish:i18n": {
        "zh-Hans": {
          "sourceRevision": 1,
          "label": "核对已安装的包装版本",
          "doc": "读取已安装 TAFFISH 启动器的身份信息，核对 version 行是否为 4.2.7-r1。别名和上游版本号都不能单独确认完整包装版本。此查询不打开数据或参考集合。\n\n阅读已有 AMRFinderPlus 报告时，应分开记录软件／包装版本和参考数据版本。后者要查原运行记录，不能从包装版本、文件名或今天安装的资源倒推。\n\n以当前报告自己的表头为准，标识列可能不同。若有 Protein id 或 Contig id，它们指向所报告的输入记录；Element symbol 是注释，Method 说明注释的判定方式。标识缺失不是阴性实测值，注释也不能直接证明表型。\n\n下文是已有报告的阅读说明；此命令不打开报告，不检查本机参考文件，也不执行分析。"
        }
      },
      "baseCommand": [
        "taf-amrfinderplus",
        "--version"
      ],
      "inputs": [],
      "stdout": "package-version.txt",
      "stderr": "package-diagnostics.txt",
      "outputs": [
        {
          "id": "package_version",
          "label": "Package identity",
          "doc": "The version field is the packaged release (4.2.7-r1 for this entry); keep the repository field with it. In a terminal these lines appear on stdout. A CWL runner collects the same text as package-version.txt.",
          "type": "File",
          "outputBinding": {
            "glob": "package-version.txt"
          }
        },
        {
          "id": "diagnostics",
          "label": "Launcher diagnostics",
          "doc": "When the launcher succeeds this stream is empty. A launcher or environment error is diagnostic text, not a report row. A CWL runner captures standard error separately.",
          "type": "File",
          "outputBinding": {
            "glob": "package-diagnostics.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This query reads nothing from standard input."
        },
        "stdout": {
          "role": "data",
          "doc": "The version field is the packaged release (4.2.7-r1 for this entry); keep the repository field with it. In a terminal these lines appear on stdout. A CWL runner collects the same text as package-version.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "When the launcher succeeds this stream is empty. A launcher or environment error is diagnostic text, not a report row. A CWL runner captures standard error separately."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "noParameters": true,
        "basis": "The single host version branch takes no values. Both emitted streams are collected."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-10",
          "scope": [
            "The release launcher prints its package identity and exits on --version before handing off to the runtime."
          ],
          "evidence": "https://github.com/taffish/amrfinderplus/blob/b9dbacaf781987128cf74dae2eddab49d9b65ee0/target/taf-amrfinderplus-v4.2.7-r1#L128-L138"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "package-identity",
            "label": "Check the installed package identity",
            "doc": "Read the identity printed by the installed TAFFISH launcher. Check that its version line says 4.2.7-r1; do not treat an alias or the upstream version alone as the packaged release. No data or reference collection is opened.\n\nFor an existing AMRFinderPlus report, keep the software/package identity and the reference-data release in separate fields. The latter belongs to the original run's provenance; do not infer it from the package version, the report filename or today's installed resources.\n\nUse the header that belongs to the report: the identifier columns can differ. Protein id or Contig id identifies the reported input record when present; Element symbol is an annotation and Method describes how that annotation was assigned. A missing identifier is not a measured negative, nor does an annotation establish phenotype.\n\nThe notes about existing reports are for reading only. This command does not open a report, test an installation's reference files or produce an analysis.",
            "taffish:textRevision": 1,
            "taffish:i18n": {
              "zh-Hans": {
                "sourceRevision": 1,
                "label": "核对已安装的包装版本",
                "doc": "读取已安装 TAFFISH 启动器的身份信息，核对 version 行是否为 4.2.7-r1。别名和上游版本号都不能单独确认完整包装版本。此查询不打开数据或参考集合。\n\n阅读已有 AMRFinderPlus 报告时，应分开记录软件／包装版本和参考数据版本。后者要查原运行记录，不能从包装版本、文件名或今天安装的资源倒推。\n\n以当前报告自己的表头为准，标识列可能不同。若有 Protein id 或 Contig id，它们指向所报告的输入记录；Element symbol 是注释，Method 说明注释的判定方式。标识缺失不是阴性实测值，注释也不能直接证明表型。\n\n下文是已有报告的阅读说明；此命令不打开报告，不检查本机参考文件，也不执行分析。"
              }
            },
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "No files, paths, database, report or input stream are needed."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "empty-job",
                "doc": "Leave the form empty. The launcher returns its identity on stdout. The query does not infer a reference-data version.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "rules": [],
            "results": [
              "identity",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/amrfinderplus/blob/b9dbacaf781987128cf74dae2eddab49d9b65ee0/target/taf-amrfinderplus-v4.2.7-r1#L128-L138"
            ]
          }
        ],
        "results": [
          {
            "key": "identity",
            "label": "Release identity",
            "doc": "The version field is the packaged release (4.2.7-r1 for this entry); keep the repository field with it. In a terminal these lines appear on stdout. A CWL runner collects the same text as package-version.txt.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/amrfinderplus/blob/b9dbacaf781987128cf74dae2eddab49d9b65ee0/target/taf-amrfinderplus-v4.2.7-r1#L128-L138"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Launcher diagnostics",
            "doc": "When the launcher succeeds this stream is empty. A launcher or environment error is diagnostic text, not a report row. A CWL runner captures standard error separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/amrfinderplus/blob/b9dbacaf781987128cf74dae2eddab49d9b65ee0/target/taf-amrfinderplus-v4.2.7-r1#L128-L138"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This coverage is for the fixed version query, not for the entire application. There are no selectable options."
        }
      }
    }
  ]
}
