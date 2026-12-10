{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "repository": "https://github.com/taffish/abricate",
    "name": "abricate",
    "version": "1.4.0-r1",
    "command": "taf-abricate"
  },
  "taffish:revision": 4,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "partial",
  "taffish:entryBasis": "Only the host package-version query is represented. Resource provenance and interpretation of an existing report are reading notes, not additional commands. Native analysis, workflows and resource management are not described here.",
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Check the installed package identity",
      "doc": "Read the identity printed by the installed TAFFISH launcher. Check that its version line says 1.4.0-r1; do not treat an alias or the upstream version alone as the packaged release. No data or reference collection is opened.\n\nIn an existing ABRicate table, DATABASE names the reference collection for a row; ACCESSION identifies a reference record. Neither column dates the collection. Record its release or acquisition date separately, using the notes that accompanied the original report. If those notes are missing, label the reference version unknown.\n\nRead %COVERAGE and %IDENTITY as two different alignment summaries, not as probabilities or direct measurements of a phenotype. A table with only its header has no reported rows; by itself it does not establish that the original input lacked a feature.\n\nThe notes about existing reports are for reading only. This command does not open a report, test an installation's reference files or produce an analysis.",
      "taffish:textRevision": 1,
      "taffish:i18n": {
        "zh-Hans": {
          "sourceRevision": 1,
          "label": "核对已安装的包装版本",
          "doc": "读取已安装 TAFFISH 启动器的身份信息，核对 version 行是否为 1.4.0-r1。别名和上游版本号都不能单独确认完整包装版本。此查询不打开数据或参考集合。\n\n阅读已有 ABRicate 表格时，DATABASE 表示该行所用的参考集合，ACCESSION 用来识别参考记录；两列都不能确定集合的日期。从原报告随附记录中另记参考版本或获取日期，没有记录就标为未知。\n\n%COVERAGE 和 %IDENTITY 是两种不同的比对摘要，不是概率，也不是表型实测值。表中只有表头表示没有报告数据行，不能单凭这一点判断原始输入中不存在某项特征。\n\n下文是已有报告的阅读说明；此命令不打开报告，不检查本机参考文件，也不执行分析。"
        }
      },
      "baseCommand": [
        "taf-abricate",
        "--version"
      ],
      "inputs": [],
      "stdout": "package-version.txt",
      "stderr": "package-diagnostics.txt",
      "outputs": [
        {
          "id": "package_version",
          "label": "Package identity",
          "doc": "The version field is the packaged release (1.4.0-r1 for this entry); keep the repository field with it. In a terminal these lines appear on stdout. A CWL runner collects the same text as package-version.txt.",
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
          "doc": "The version field is the packaged release (1.4.0-r1 for this entry); keep the repository field with it. In a terminal these lines appear on stdout. A CWL runner collects the same text as package-version.txt."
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
          "evidence": "https://github.com/taffish/abricate/blob/edf81d31bd6cb54f04e82fe0c951d5dda74fc98d/target/taf-abricate-v1.4.0-r1#L128-L138"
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
            "doc": "Read the identity printed by the installed TAFFISH launcher. Check that its version line says 1.4.0-r1; do not treat an alias or the upstream version alone as the packaged release. No data or reference collection is opened.\n\nIn an existing ABRicate table, DATABASE names the reference collection for a row; ACCESSION identifies a reference record. Neither column dates the collection. Record its release or acquisition date separately, using the notes that accompanied the original report. If those notes are missing, label the reference version unknown.\n\nRead %COVERAGE and %IDENTITY as two different alignment summaries, not as probabilities or direct measurements of a phenotype. A table with only its header has no reported rows; by itself it does not establish that the original input lacked a feature.\n\nThe notes about existing reports are for reading only. This command does not open a report, test an installation's reference files or produce an analysis.",
            "taffish:textRevision": 1,
            "taffish:i18n": {
              "zh-Hans": {
                "sourceRevision": 1,
                "label": "核对已安装的包装版本",
                "doc": "读取已安装 TAFFISH 启动器的身份信息，核对 version 行是否为 1.4.0-r1。别名和上游版本号都不能单独确认完整包装版本。此查询不打开数据或参考集合。\n\n阅读已有 ABRicate 表格时，DATABASE 表示该行所用的参考集合，ACCESSION 用来识别参考记录；两列都不能确定集合的日期。从原报告随附记录中另记参考版本或获取日期，没有记录就标为未知。\n\n%COVERAGE 和 %IDENTITY 是两种不同的比对摘要，不是概率，也不是表型实测值。表中只有表头表示没有报告数据行，不能单凭这一点判断原始输入中不存在某项特征。\n\n下文是已有报告的阅读说明；此命令不打开报告，不检查本机参考文件，也不执行分析。"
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
              "https://github.com/taffish/abricate/blob/edf81d31bd6cb54f04e82fe0c951d5dda74fc98d/target/taf-abricate-v1.4.0-r1#L128-L138"
            ]
          }
        ],
        "results": [
          {
            "key": "identity",
            "label": "Release identity",
            "doc": "The version field is the packaged release (1.4.0-r1 for this entry); keep the repository field with it. In a terminal these lines appear on stdout. A CWL runner collects the same text as package-version.txt.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/abricate/blob/edf81d31bd6cb54f04e82fe0c951d5dda74fc98d/target/taf-abricate-v1.4.0-r1#L128-L138"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Launcher diagnostics",
            "doc": "When the launcher succeeds this stream is empty. A launcher or environment error is diagnostic text, not a report row. A CWL runner captures standard error separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/abricate/blob/edf81d31bd6cb54f04e82fe0c951d5dda74fc98d/target/taf-abricate-v1.4.0-r1#L128-L138"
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
