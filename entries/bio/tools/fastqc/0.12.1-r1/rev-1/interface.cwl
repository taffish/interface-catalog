{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 1,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The packaged TAF entry calls FastQC. Its available release surfaces are file QC, finite FASTQ stdin, grouped basecalled FAST5 on amd64, and help/version. The tagged wrapper provides its own help, version and compile preview. The original Java interactive mode cannot start in the headless release image.",
  "taffish:app": {
    "repository": "https://github.com/taffish/fastqc",
    "name": "fastqc",
    "version": "0.12.1-r1",
    "command": "taf-fastqc"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a FastQC task",
      "doc": "Open the tagged wrapper guide with --help or -h. To learn ordinary file QC, finite FASTQ stdin or grouped FAST5, open that task. The native FastQC help action shows upstream options.",
      "baseCommand": [
        "taf-fastqc",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The wrapper guide is on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "A successful guide query leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The wrapper guide is on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A successful guide query leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#files",
            "#stdin",
            "#nano",
            "#tool-help",
            "#tool-version",
            "#package-version",
            "#preview"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Choose a FastQC task",
            "doc": "Open the tagged wrapper guide with --help or -h. To learn ordinary file QC, finite FASTQ stdin or grouped FAST5, open that task. The native FastQC help action shows upstream options.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Open the tagged wrapper guide with --help or -h. To learn ordinary file QC, finite FASTQ stdin or grouped FAST5, open that task. The native FastQC help action shows upstream options.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The wrapper guide is on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A successful guide query leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Read the wrapper version",
      "doc": "Read the packaged App identity without starting the container.",
      "baseCommand": [
        "taf-fastqc",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Look for version: 0.12.1-r1 in the wrapper report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Inspect the captured diagnostic stream if the query fails.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Look for version: 0.12.1-r1 in the wrapper report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream if the query fails."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md"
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
            "key": "show",
            "label": "Read the wrapper version",
            "doc": "Read the packaged App identity without starting the container.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/host-version/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the packaged App identity without starting the container.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Look for version: 0.12.1-r1 in the wrapper report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/host-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/host-version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview the generated container command",
      "doc": "Inspect the generated shell without running FastQC. A separator after --compile can be retained as a native argument.",
      "baseCommand": [
        "taf-fastqc",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The last command in the preview names the packaged image and fastqc.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Inspect the captured diagnostic stream if the query fails.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The last command in the preview names the packaged image and fastqc."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream if the query fails."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md"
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
            "key": "show",
            "label": "Preview the generated container command",
            "doc": "Inspect the generated shell without running FastQC. A separator after --compile can be retained as a native argument.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/compile-docker-default/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the generated shell without running FastQC. A separator after --compile can be retained as a native argument.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The last command in the preview names the packaged image and fastqc.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/compile-docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/compile-docker-default/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#tool-help",
      "class": "CommandLineTool",
      "label": "Read native FastQC help",
      "doc": "Read the original FastQC options. The tagged wrapper also accepts taf-fastqc -- --help. Use --contaminants and --dir in full as the two printed abbreviations are ambiguous in this parser.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native help is on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Inspect the captured diagnostic stream if the query fails.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The native help is on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream if the query fails."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md"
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
            "key": "show",
            "label": "Read native FastQC help",
            "doc": "Read the original FastQC options. The tagged wrapper also accepts taf-fastqc -- --help. Use --contaminants and --dir in full as the two printed abbreviations are ambiguous in this parser.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the original FastQC options. The tagged wrapper also accepts taf-fastqc -- --help. Use --contaminants and --dir in full as the two printed abbreviations are ambiguous in this parser.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native help is on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#tool-version",
      "class": "CommandLineTool",
      "label": "Read the native FastQC version",
      "doc": "Request the upstream version inside the pinned release image. The tagged wrapper also accepts taf-fastqc -- --version.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native version is FastQC v0.12.1.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Inspect the captured diagnostic stream if the query fails.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The native version is FastQC v0.12.1."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream if the query fails."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md"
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
            "key": "show",
            "label": "Read the native FastQC version",
            "doc": "Request the upstream version inside the pinned release image. The tagged wrapper also accepts taf-fastqc -- --version.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request the upstream version inside the pinned release image. The tagged wrapper also accepts taf-fastqc -- --version.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native version is FastQC v0.12.1.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#files",
      "class": "CommandLineTool",
      "label": "Generate QC reports from named reads or alignments",
      "doc": "Pass one or more FASTQ, gzip/bzip2 FASTQ, SAM or BAM files. With a filename first, use taf-fastqc fastqc reads.fastq. The wrapper in command mode takes a bare initial filename as the container command. An option-first call such as taf-fastqc --outdir . reads.fastq selects FastQC. Ordinary files have separate reports. Casava chunks are grouped when requested. A basecalled FAST5 file can also be read on the indexed amd64 build.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc"
      ],
      "inputs": [
        {
          "id": "files",
          "label": "Read or alignment files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 90,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the inputs inspected by this run.\nValue: One or more file paths supplied as separate positional words.\nIf omitted: This form requires named input.\nConditions: Use original chunk names for Casava grouping. The output directory must be writable.\nExample: Pass reads.fastq and other.fastq as two positional paths."
        },
        {
          "id": "outdir",
          "label": "Existing report directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where FastQC writes reports.\nValue: An existing writable directory inside the runtime. Use . for the CWL job directory.\nIf omitted: Named inputs write beside the input. A named stdin stream writes in the working directory.\nConditions: FastQC does not create the directory. Use an explicit writable destination for staged or read-only data.\nExample: Pass --outdir ..",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir",
            "short": "-o"
          }
        },
        {
          "id": "extract",
          "label": "Extract the ZIP",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--extract"
          },
          "doc": "Purpose: Write a directory containing the report data, summary, graphs and the report HTML.\nValue: A switch taking no value.\nIf omitted: The command-line run keeps the HTML and ZIP in the tested release.\nConditions: The extracted directory takes the report stem. To remove the generated ZIP as well, select --delete.\nExample: Enable --extract.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extract"
          }
        },
        {
          "id": "noextract",
          "label": "Keep the ZIP packed",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--noextract"
          },
          "doc": "Purpose: Explicitly suppress creation of an extracted report directory.\nValue: A switch taking no value.\nIf omitted: With no extraction switch the tested CLI writes an HTML file and a ZIP.\nConditions: The last extraction switch wins in the native command. In this form --noextract is emitted after --extract.\nExample: Enable --noextract.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noextract"
          }
        },
        {
          "id": "delete",
          "label": "Remove the extracted ZIP",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--delete"
          },
          "doc": "Purpose: Remove this job's newly created ZIP after extraction.\nValue: A switch taking no value.\nIf omitted: The generated ZIP is retained.\nConditions: --extract --delete retains the HTML and the extracted tree. --delete alone and --noextract --delete both retain the ZIP in this release.\nExample: Enable --delete.",
          "taffish:cli": {
            "origin": "local",
            "long": "--delete"
          }
        },
        {
          "id": "format",
          "label": "Input sequence format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Force the input reader and optionally select mapped alignments.\nValue: fastq, sam, bam, sam_mapped or bam_mapped.\nIf omitted: The reader is selected from the filename and input representation.\nConditions: Use a mapped variant when the QC values should count only mapped records. A finite FASTQ stream uses the separate stdin form.\nExample: Pass --format sam_mapped.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "threads",
          "label": "Concurrent input files",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the maximum number of files processed concurrently.\nValue: A positive integer for an explicit worker count. Zero leaves the setting unset in this launcher.\nIf omitted: The single-file JVM starts with the base heap setting.\nConditions: The launcher requests a JVM heap of memory times threads in MB. This option parallelizes files.\nExample: Pass --threads 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "memory",
          "label": "Base memory per file",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--memory"
          },
          "doc": "Purpose: Set the base Java heap budget used for each concurrent file.\nValue: An integer in MB from 100 through 10000. Zero selects the default.\nIf omitted: The Perl launcher uses 512 MB.\nConditions: With --threads 2 and --memory 128 the JVM reported 256 MiB. The 250 MB wording alongside --threads in the printed help differs from this release's launcher.\nExample: Pass --memory 128.",
          "taffish:cli": {
            "origin": "local",
            "long": "--memory"
          }
        },
        {
          "id": "svg",
          "label": "Embed SVG plots",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--svg"
          },
          "doc": "Purpose: Use SVG for report plot images embedded in the HTML.\nValue: A switch taking no value.\nIf omitted: The HTML embeds PNG plots and icons.\nConditions: The ZIP's Images directory also contains SVGs in default runs. Inspect the image media types in HTML to identify the requested rendering mode.\nExample: Enable --svg.",
          "taffish:cli": {
            "origin": "local",
            "long": "--svg"
          }
        },
        {
          "id": "nogroup",
          "label": "Show individual base positions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--nogroup"
          },
          "doc": "Purpose: Show per-base results at individual read positions.\nValue: A switch taking no value.\nIf omitted: FastQC chooses position groups for longer reads.\nConditions: Choose one grouping strategy. Combining --nogroup and --expgroup is rejected.\nExample: Enable --nogroup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nogroup"
          }
        },
        {
          "id": "expgroup",
          "label": "Use exponential position groups",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--expgroup"
          },
          "doc": "Purpose: Use progressively wider base-position intervals on longer reads.\nValue: A switch taking no value.\nIf omitted: The normal grouping algorithm chooses the intervals.\nConditions: --nogroup is incompatible. The intervals may coincide at short lengths. Inspect the first column of Per base sequence quality.\nExample: Enable --expgroup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--expgroup"
          }
        },
        {
          "id": "min_length",
          "label": "Display length for grouping",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--min_length"
          },
          "doc": "Purpose: Set an artificial minimum length used to build positional groups.\nValue: A length in bases. The launcher treats zero as unset.\nIf omitted: Grouping uses the observed data.\nConditions: The example uses the observed maximum. Some requested display lengths leave the report incomplete in this release. Check the exit status and the ZIP before using a report.\nExample: Pass --min_length 180.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length"
          }
        },
        {
          "id": "dup_length",
          "label": "Prefix for duplicate detection",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--dup_length"
          },
          "doc": "Purpose: Limit the part of each read used to identify duplicate and overrepresented sequences.\nValue: A positive number of leading bases. Zero leaves the native setting unset.\nIf omitted: FastQC uses its standard duplicate-key behavior.\nConditions: A shorter common prefix can group reads with different tails. Read the deduplicated percentage in Sequence Duplication Levels.\nExample: Pass --dup_length 12.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dup_length"
          }
        },
        {
          "id": "casava",
          "label": "Group Casava chunks",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--casava"
          },
          "doc": "Purpose: Combine matching Casava chunk filenames and account for the vendor filter in each header.\nValue: A switch taking no value.\nIf omitted: Named files produce separate reports.\nConditions: Use the original _001.fastq.gz, _002.fastq.gz style names. This version also grouped the corresponding .fastq names. A single stdin stream has no sibling files to group.\nExample: Enable --casava.",
          "taffish:cli": {
            "origin": "local",
            "long": "--casava"
          }
        },
        {
          "id": "nofilter",
          "label": "Include vendor-flagged reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--nofilter"
          },
          "doc": "Purpose: Include records marked as poor quality in Casava headers.\nValue: A switch taking no value.\nIf omitted: With --casava the flagged records are reported separately and excluded from the retained total.\nConditions: With --casava --nofilter all supplied records contribute to Total Sequences. This option does not turn FastQC into a read-filtering writer.\nExample: Enable --nofilter.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nofilter"
          }
        },
        {
          "id": "adapters",
          "label": "Adapter list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--adapters",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the named sequences used by the Adapter Content module.\nValue: A text file with an adapter name, a tab and its sequence per entry. Lines beginning with # are comments.\nIf omitted: Uses the packaged adapter list.\nConditions: Pass a readable file. Its adapter names appear in the module table.\nExample: Select adapters.txt for --adapters.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapters",
            "short": "-a"
          }
        },
        {
          "id": "contaminants",
          "label": "Contaminant reference list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--contaminants",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Label matches in the Overrepresented sequences module using a custom reference list.\nValue: A readable tab-separated text file of names and sequences. Lines beginning with # are comments.\nIf omitted: Uses the packaged contaminant list.\nConditions: Spell this option --contaminants. The printed -c abbreviation is ambiguous in the released parser.\nExample: Select contaminants.txt for --contaminants.",
          "taffish:cli": {
            "origin": "local",
            "long": "--contaminants"
          }
        },
        {
          "id": "limits",
          "label": "Module limits file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 17,
            "prefix": "--limits",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply FastQC's module status thresholds and inclusion settings.\nValue: A readable text file in the format of Configuration/limits.txt, using module, setting and value columns.\nIf omitted: Uses the packaged limits file. Its Kmer Content module is disabled.\nConditions: The supplied example enables Kmer Content. Check the module's presence in fastqc_data.txt.\nExample: Select kmer-limits.txt for --limits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--limits",
            "short": "-l"
          }
        },
        {
          "id": "kmers",
          "label": "Length for the Kmer Content module",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--kmers"
          },
          "doc": "Purpose: Select the word length used when FastQC computes Kmer Content.\nValue: An integer from 2 to 10. Zero leaves the native setting unset.\nIf omitted: The native help specifies 7.\nConditions: The packaged limits disable this module. Supply a limits file that enables it to obtain the table.\nExample: Pass --kmers 5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmers",
            "short": "-k"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress ordinary analysis progress messages.\nValue: A switch taking no value.\nIf omitted: Started, progress and completion diagnostics may appear on stderr.\nConditions: Diagnostics for unreadable inputs can still appear. Verify the expected reports.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "dir",
          "label": "Temporary-file directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose a writable in-container directory for temporary files.\nValue: An existing directory path inside the runtime.\nIf omitted: Uses Java's system temporary directory.\nConditions: Use the full --dir spelling. The printed -d abbreviation is ambiguous in the released parser.\nExample: Pass --dir /tmp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir"
          }
        },
        {
          "id": "java",
          "label": "Java interpreter path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--java",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the Java interpreter inside the container.\nValue: A path to the available Java executable.\nIf omitted: The packaged launcher uses java from PATH.\nConditions: An explicit path is reported on stderr. The example uses the JVM included in the pinned image.\nExample: Pass --java /usr/bin/java.",
          "taffish:cli": {
            "origin": "local",
            "long": "--java",
            "short": "-j"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The analysis writes reports to files. Some modes also print grouping or status text to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Inspect stderr for progress, skipped input and analysis errors. An unreadable filename can be skipped with exit zero. Verify each expected report.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "html_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Per-sample HTML reports",
          "doc": "Open these HTML files to review the enabled quality modules. Verify one report per intended input or grouped sample.",
          "outputBinding": {
            "glob": [
              "*_fastqc.html",
              "*/*_fastqc.html"
            ]
          }
        },
        {
          "id": "zip_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "FastQC result archives",
          "doc": "Read the report's fastqc_data.txt for module tables and summary.txt for statuses. A successful extract-and-delete run removes its generated ZIP.",
          "outputBinding": {
            "glob": [
              "*_fastqc.zip",
              "*/*_fastqc.zip"
            ]
          }
        },
        {
          "id": "extracted_reports",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Extracted report directories",
          "doc": "When extraction is requested, inspect fastqc_data.txt, summary.txt, the report HTML and its image files here.",
          "outputBinding": {
            "glob": [
              "*_fastqc",
              "*/*_fastqc"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The analysis writes reports to files. Some modes also print grouping or status text to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for progress, skipped input and analysis errors. An unreadable filename can be skipped with exit zero. Verify each expected report."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Automatic collection covers standard report names at the job root or one subdirectory below it. Reports beside external staged inputs, in deeper directories or at external paths need separate retrieval."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Fixed release on artificial read data. Report formats, input accounting and native diagnostics were checked. FAST5 interpretation was verified on linux/amd64."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "format"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "casava"
              },
              {
                "input": "nofilter"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "memory-range",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "memory"
                  },
                  "value": 0
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "memory"
                      },
                      "value": 100
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "memory"
                      },
                      "value": 10000
                    }
                  ]
                }
              ]
            },
            "doc": "Base memory is zero for the default, or between 100 and 10000 MB.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "memory"
              }
            }
          },
          {
            "key": "kmer-range",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "kmers"
                  },
                  "value": 0
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "kmers"
                      },
                      "value": 2
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "kmers"
                      },
                      "value": 10
                    }
                  ]
                }
              ]
            },
            "doc": "Choose zero for the default or a kmer length from 2 through 10.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "kmers"
              }
            }
          },
          {
            "key": "worker-count",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Zero leaves the native setting unset. An explicit worker count must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "one-grouping",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "nogroup"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "expgroup"
                    }
                  }
                }
              ]
            },
            "doc": "The native program rejects --nogroup together with --expgroup.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "input-files",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "files"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "files"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "Supply at least one named input to the non-interactive file form.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "file-format",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "format"
                  },
                  "value": "fastq"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "format"
                  },
                  "value": "sam"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "format"
                  },
                  "value": "bam"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "format"
                  },
                  "value": "sam_mapped"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "format"
                  },
                  "value": "bam_mapped"
                }
              ]
            },
            "doc": "Choose one sequence format supported by this release.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "format"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "quality",
            "label": "Inspect one or more read files",
            "doc": "Generate a report for each input. Check the report count, the input name and the Basic Statistics table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "format"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "casava"
              },
              {
                "input": "nofilter"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Analyze reads.fastq and collect its HTML and ZIP from the job directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Read a gzip-compressed FASTQ and suppress ordinary progress.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "compressed.fastq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "bzip2",
                "doc": "Read a bzip2-compressed FASTQ and confirm four sequences in the report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "compressed.fastq.bz2"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "force-fastq",
                "doc": "Force FASTQ parsing for a file with a nonstandard extension.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "lane.data"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastq"
                  }
                ]
              },
              {
                "key": "multi",
                "doc": "Process two unrelated input files with two file workers and a base heap of 128 MB. Expect two independent reports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      },
                      {
                        "class": "File",
                        "location": "other.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "memory"
                    },
                    "value": 128
                  }
                ]
              },
              {
                "key": "runtime",
                "doc": "Use the image's Java executable and writable temporary directory. Read generated reports from the job directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "java"
                    },
                    "value": "/usr/bin/java"
                  },
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": "/tmp"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "default-values",
                "doc": "Pass zero for the three settings which this Perl launcher treats as unset.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "memory"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "kmers"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "single-fast5",
                "doc": "On the indexed Linux amd64 image, analyze one basecalled FAST5 by its extension. Check the one sequence in the resulting report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "signals/neutral_lane_run_read_1.fast5"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quality",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "files"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "beside-input",
            "label": "Write reports beside named inputs",
            "doc": "Omit the output directory. Native FastQC writes next to each input. A CWL runner may keep those reports beside staged data outside its returned output directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "format"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "casava"
              },
              {
                "input": "nofilter"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Process reads.fastq with the native destination. Use a writable input location and inspect the report pair beside that file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-beside-input",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outdir"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive",
              "beside"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "alignments",
            "label": "Compare all records or just mapped reads",
            "doc": "Force SAM or BAM parsing. The mapped variants report only mapped records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "format"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "casava"
              },
              {
                "input": "nofilter"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read all three records in the SAM file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "align.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  }
                ]
              },
              {
                "key": "mapped-sam",
                "doc": "Measure the two mapped SAM records, totaling 84 bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "align.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam_mapped"
                  }
                ]
              },
              {
                "key": "all-bam",
                "doc": "Measure all three BAM records, totaling 112 bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "align.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bam"
                  }
                ]
              },
              {
                "key": "mapped-bam",
                "doc": "Select the two mapped BAM records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "align.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bam_mapped"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-alignments",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "sam"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "bam"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "sam_mapped"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "bam_mapped"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "casava-chunks",
            "label": "Combine Casava chunks",
            "doc": "Combine numbered chunks with matching sample and mate names. Compare the retained and vendor-flagged counts in fastqc_data.txt.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "casava"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "format"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "nofilter"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "casava"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Group the two gzip chunks and exclude vendor-flagged reads. The report has two counted reads and two flagged reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample_S1_L001_R1_001.fastq.gz"
                      },
                      {
                        "class": "File",
                        "location": "sample_S1_L001_R1_002.fastq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "casava"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "include-flagged",
                "doc": "Include all four reads in the grouped report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample_S1_L001_R1_001.fastq.gz"
                      },
                      {
                        "class": "File",
                        "location": "sample_S1_L001_R1_002.fastq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "casava"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nofilter"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "plain-chunks",
                "doc": "Use the complete numbered .fastq names accepted by this release.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample_S1_L001_R1_001.fastq"
                      },
                      {
                        "class": "File",
                        "location": "sample_S1_L001_R1_002.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "casava"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-casava-chunks",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "casava"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "archive",
            "label": "Choose which report products to keep",
            "doc": "Inspect the separate HTML, ZIP and extracted directory at the selected destination.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "format"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "casava"
              },
              {
                "input": "nofilter"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "extract"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep the HTML, ZIP and extracted report tree.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "extract"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "unpacked-only",
                "doc": "Retain the HTML and extracted tree while removing this new ZIP.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "extract"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "delete"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "packed",
                "doc": "Explicitly keep the HTML and ZIP with no extracted tree.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "noextract"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "delete-alone",
                "doc": "Observe that --delete alone keeps the ZIP.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "delete"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "packed-delete",
                "doc": "With --noextract and --delete, the generated ZIP remains.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "noextract"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "delete"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-archive",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "extract"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "noextract"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "delete"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "plots",
            "label": "Inspect positional and duplicate summaries",
            "doc": "Select a position grouping or set the duplicate prefix and consult the relevant module tables.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "format"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "casava"
              },
              {
                "input": "nofilter"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nogroup"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display each of the 180 observed positions individually.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "long.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "nogroup"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "exponential",
                "doc": "Use exponential position bins on the longer reads and inspect the bin boundaries.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "longer.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "expgroup"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "display-length",
                "doc": "Set the grouping length to the observed maximum of 180 bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "long.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 180
                  }
                ]
              },
              {
                "key": "prefix",
                "doc": "Compare duplicate keys using twelve leading bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "dup.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "dup_length"
                    },
                    "value": 12
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-plots",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "nogroup"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "expgroup"
                          },
                          "value": true
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "min_length"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "dup_length"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "custom-modules",
            "label": "Supply report references and module settings",
            "doc": "Use the supplied reference lists and limits file. Inspect enabled modules, their data and the embedded plot format.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "svg"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "format"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "casava"
              },
              {
                "input": "nofilter"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "svg"
              },
              {
                "input": "extract"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable the Kmer Content module with length five. Include the named control, adapter and SVG plots in the extracted report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "control.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "limits"
                    },
                    "value": {
                      "class": "File",
                      "location": "kmer-limits.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "kmers"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "adapters"
                    },
                    "value": {
                      "class": "File",
                      "location": "adapters.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "contaminants"
                    },
                    "value": {
                      "class": "File",
                      "location": "contaminants.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "svg"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "extract"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-custom-modules",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "limits"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The analysis writes reports to files. Some modes also print grouping or status text to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for progress, skipped input and analysis errors. An unreadable filename can be skipped with exit zero. Verify each expected report.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "html",
            "label": "QC HTML",
            "doc": "One HTML per successfully processed input or sample group. A WARN or FAIL module grade can occur in a successfully generated report.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "data",
            "label": "QC tables and summary",
            "doc": "Use Basic Statistics in fastqc_data.txt for Total Sequences, Total Bases and Sequences flagged as poor quality. summary.txt lists module grades. Casava groups can show the first chunk in Basic Statistics and a group name in summary.txt.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "archive",
            "label": "ZIP and extracted files",
            "doc": "By default the tested CLI writes a ZIP. --extract adds a tree, and --extract --delete keeps that tree and the top-level HTML.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          },
          {
            "key": "beside",
            "label": "Reports beside the input",
            "doc": "Without --outdir, inspect the writable parent of each named input. These files may be outside the CWL return directory.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/OfflineRunner/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/CasavaBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/wrapper-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr",
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#stdin",
      "class": "CommandLineTool",
      "label": "Generate a QC report from finite FASTQ standard input",
      "doc": "Redirect a finite uncompressed FASTQ to native stdin and pass the single token stdin or stdin:NAME. For stdin:lane the HTML and ZIP use lane_fastqc. Use named files for SAM and BAM. A lone dash is treated as a missing filename by this release.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc",
        "--format",
        "fastq"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "FASTQ supplying stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Redirect this local FASTQ to the native standard input.\nValue: One finite uncompressed FASTQ file.\nIf omitted: Required for the CWL stdin form.\nConditions: The shell CLI can also receive a finite pipe.\nExample: Select reads.fastq to supply the input stream."
        },
        {
          "id": "stream_operand",
          "label": "FastQC stdin name",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 95,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass the special native operand that identifies standard input.\nValue: Use stdin or stdin:NAME with a simple report basename.\nIf omitted: Required to select stdin in the native command.\nConditions: Supply this as the only positional operand. Use the literal stdin or the stdin:NAME spelling. The form checks for an empty string; the native parser interprets the spelling. A dash is treated as a filename.\nExample: Pass stdin:lane to create lane_fastqc.html."
        },
        {
          "id": "outdir",
          "label": "Existing report directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where FastQC writes reports.\nValue: An existing writable directory inside the runtime. Use . for the CWL job directory.\nIf omitted: Named inputs write beside the input. A named stdin stream writes in the working directory.\nConditions: FastQC does not create the directory. Use an explicit writable destination for staged or read-only data.\nExample: Pass --outdir ..",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir",
            "short": "-o"
          }
        },
        {
          "id": "extract",
          "label": "Extract the ZIP",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--extract"
          },
          "doc": "Purpose: Write a directory containing the report data, summary, graphs and the report HTML.\nValue: A switch taking no value.\nIf omitted: The command-line run keeps the HTML and ZIP in the tested release.\nConditions: The extracted directory takes the report stem. To remove the generated ZIP as well, select --delete.\nExample: Enable --extract.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extract"
          }
        },
        {
          "id": "noextract",
          "label": "Keep the ZIP packed",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--noextract"
          },
          "doc": "Purpose: Explicitly suppress creation of an extracted report directory.\nValue: A switch taking no value.\nIf omitted: With no extraction switch the tested CLI writes an HTML file and a ZIP.\nConditions: The last extraction switch wins in the native command. In this form --noextract is emitted after --extract.\nExample: Enable --noextract.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noextract"
          }
        },
        {
          "id": "delete",
          "label": "Remove the extracted ZIP",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--delete"
          },
          "doc": "Purpose: Remove this job's newly created ZIP after extraction.\nValue: A switch taking no value.\nIf omitted: The generated ZIP is retained.\nConditions: --extract --delete retains the HTML and the extracted tree. --delete alone and --noextract --delete both retain the ZIP in this release.\nExample: Enable --delete.",
          "taffish:cli": {
            "origin": "local",
            "long": "--delete"
          }
        },
        {
          "id": "threads",
          "label": "Concurrent input files",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the maximum number of files processed concurrently.\nValue: A positive integer for an explicit worker count. Zero leaves the setting unset in this launcher.\nIf omitted: The single-file JVM starts with the base heap setting.\nConditions: The launcher requests a JVM heap of memory times threads in MB. This option parallelizes files.\nExample: Pass --threads 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "memory",
          "label": "Base memory per file",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--memory"
          },
          "doc": "Purpose: Set the base Java heap budget used for each concurrent file.\nValue: An integer in MB from 100 through 10000. Zero selects the default.\nIf omitted: The Perl launcher uses 512 MB.\nConditions: With --threads 2 and --memory 128 the JVM reported 256 MiB. The 250 MB wording alongside --threads in the printed help differs from this release's launcher.\nExample: Pass --memory 128.",
          "taffish:cli": {
            "origin": "local",
            "long": "--memory"
          }
        },
        {
          "id": "svg",
          "label": "Embed SVG plots",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--svg"
          },
          "doc": "Purpose: Use SVG for report plot images embedded in the HTML.\nValue: A switch taking no value.\nIf omitted: The HTML embeds PNG plots and icons.\nConditions: The ZIP's Images directory also contains SVGs in default runs. Inspect the image media types in HTML to identify the requested rendering mode.\nExample: Enable --svg.",
          "taffish:cli": {
            "origin": "local",
            "long": "--svg"
          }
        },
        {
          "id": "nogroup",
          "label": "Show individual base positions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--nogroup"
          },
          "doc": "Purpose: Show per-base results at individual read positions.\nValue: A switch taking no value.\nIf omitted: FastQC chooses position groups for longer reads.\nConditions: Choose one grouping strategy. Combining --nogroup and --expgroup is rejected.\nExample: Enable --nogroup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nogroup"
          }
        },
        {
          "id": "expgroup",
          "label": "Use exponential position groups",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--expgroup"
          },
          "doc": "Purpose: Use progressively wider base-position intervals on longer reads.\nValue: A switch taking no value.\nIf omitted: The normal grouping algorithm chooses the intervals.\nConditions: --nogroup is incompatible. The intervals may coincide at short lengths. Inspect the first column of Per base sequence quality.\nExample: Enable --expgroup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--expgroup"
          }
        },
        {
          "id": "min_length",
          "label": "Display length for grouping",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--min_length"
          },
          "doc": "Purpose: Set an artificial minimum length used to build positional groups.\nValue: A length in bases. The launcher treats zero as unset.\nIf omitted: Grouping uses the observed data.\nConditions: The example uses the observed maximum. Some requested display lengths leave the report incomplete in this release. Check the exit status and the ZIP before using a report.\nExample: Pass --min_length 180.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length"
          }
        },
        {
          "id": "dup_length",
          "label": "Prefix for duplicate detection",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--dup_length"
          },
          "doc": "Purpose: Limit the part of each read used to identify duplicate and overrepresented sequences.\nValue: A positive number of leading bases. Zero leaves the native setting unset.\nIf omitted: FastQC uses its standard duplicate-key behavior.\nConditions: A shorter common prefix can group reads with different tails. Read the deduplicated percentage in Sequence Duplication Levels.\nExample: Pass --dup_length 12.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dup_length"
          }
        },
        {
          "id": "casava",
          "label": "Group Casava chunks",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--casava"
          },
          "doc": "Purpose: Combine matching Casava chunk filenames and account for the vendor filter in each header.\nValue: A switch taking no value.\nIf omitted: Named files produce separate reports.\nConditions: Use the original _001.fastq.gz, _002.fastq.gz style names. This version also grouped the corresponding .fastq names. A single stdin stream has no sibling files to group.\nExample: Enable --casava.",
          "taffish:cli": {
            "origin": "local",
            "long": "--casava"
          }
        },
        {
          "id": "nofilter",
          "label": "Include vendor-flagged reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--nofilter"
          },
          "doc": "Purpose: Include records marked as poor quality in Casava headers.\nValue: A switch taking no value.\nIf omitted: With --casava the flagged records are reported separately and excluded from the retained total.\nConditions: With --casava --nofilter all supplied records contribute to Total Sequences. This option does not turn FastQC into a read-filtering writer.\nExample: Enable --nofilter.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nofilter"
          }
        },
        {
          "id": "adapters",
          "label": "Adapter list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--adapters",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the named sequences used by the Adapter Content module.\nValue: A text file with an adapter name, a tab and its sequence per entry. Lines beginning with # are comments.\nIf omitted: Uses the packaged adapter list.\nConditions: Pass a readable file. Its adapter names appear in the module table.\nExample: Select adapters.txt for --adapters.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapters",
            "short": "-a"
          }
        },
        {
          "id": "contaminants",
          "label": "Contaminant reference list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--contaminants",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Label matches in the Overrepresented sequences module using a custom reference list.\nValue: A readable tab-separated text file of names and sequences. Lines beginning with # are comments.\nIf omitted: Uses the packaged contaminant list.\nConditions: Spell this option --contaminants. The printed -c abbreviation is ambiguous in the released parser.\nExample: Select contaminants.txt for --contaminants.",
          "taffish:cli": {
            "origin": "local",
            "long": "--contaminants"
          }
        },
        {
          "id": "limits",
          "label": "Module limits file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 17,
            "prefix": "--limits",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply FastQC's module status thresholds and inclusion settings.\nValue: A readable text file in the format of Configuration/limits.txt, using module, setting and value columns.\nIf omitted: Uses the packaged limits file. Its Kmer Content module is disabled.\nConditions: The supplied example enables Kmer Content. Check the module's presence in fastqc_data.txt.\nExample: Select kmer-limits.txt for --limits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--limits",
            "short": "-l"
          }
        },
        {
          "id": "kmers",
          "label": "Length for the Kmer Content module",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--kmers"
          },
          "doc": "Purpose: Select the word length used when FastQC computes Kmer Content.\nValue: An integer from 2 to 10. Zero leaves the native setting unset.\nIf omitted: The native help specifies 7.\nConditions: The packaged limits disable this module. Supply a limits file that enables it to obtain the table.\nExample: Pass --kmers 5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmers",
            "short": "-k"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress ordinary analysis progress messages.\nValue: A switch taking no value.\nIf omitted: Started, progress and completion diagnostics may appear on stderr.\nConditions: Diagnostics for unreadable inputs can still appear. Verify the expected reports.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "dir",
          "label": "Temporary-file directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose a writable in-container directory for temporary files.\nValue: An existing directory path inside the runtime.\nIf omitted: Uses Java's system temporary directory.\nConditions: Use the full --dir spelling. The printed -d abbreviation is ambiguous in the released parser.\nExample: Pass --dir /tmp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir"
          }
        },
        {
          "id": "java",
          "label": "Java interpreter path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--java",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the Java interpreter inside the container.\nValue: A path to the available Java executable.\nIf omitted: The packaged launcher uses java from PATH.\nConditions: An explicit path is reported on stderr. The example uses the JVM included in the pinned image.\nExample: Pass --java /usr/bin/java.",
          "taffish:cli": {
            "origin": "local",
            "long": "--java",
            "short": "-j"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The analysis writes reports to files. Some modes also print grouping or status text to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Inspect stderr for progress, skipped input and analysis errors. An unreadable filename can be skipped with exit zero. Verify each expected report.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "html_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Per-sample HTML reports",
          "doc": "Open these HTML files to review the enabled quality modules. Verify one report per intended input or grouped sample.",
          "outputBinding": {
            "glob": [
              "*_fastqc.html",
              "*/*_fastqc.html"
            ]
          }
        },
        {
          "id": "zip_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "FastQC result archives",
          "doc": "Read the report's fastqc_data.txt for module tables and summary.txt for statuses. A successful extract-and-delete run removes its generated ZIP.",
          "outputBinding": {
            "glob": [
              "*_fastqc.zip",
              "*/*_fastqc.zip"
            ]
          }
        },
        {
          "id": "extracted_reports",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Extracted report directories",
          "doc": "When extraction is requested, inspect fastqc_data.txt, summary.txt, the report HTML and its image files here.",
          "outputBinding": {
            "glob": [
              "*_fastqc",
              "*/*_fastqc"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "One finite, uncompressed FASTQ stream supplied from the selected local file."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The analysis writes reports to files. Some modes also print grouping or status text to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for progress, skipped input and analysis errors. An unreadable filename can be skipped with exit zero. Verify each expected report."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Automatic collection covers standard report names at the job root or one subdirectory below it. Reports beside external staged inputs, in deeper directories or at external paths need separate retrieval."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Fixed release on artificial read data. Report formats, input accounting and native diagnostics were checked. FAST5 interpretation was verified on linux/amd64."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "stream_operand"
              },
              {
                "input": "outdir"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "casava"
              },
              {
                "input": "nofilter"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "memory-range",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "memory"
                  },
                  "value": 0
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "memory"
                      },
                      "value": 100
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "memory"
                      },
                      "value": 10000
                    }
                  ]
                }
              ]
            },
            "doc": "Base memory is zero for the default, or between 100 and 10000 MB.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "memory"
              }
            }
          },
          {
            "key": "kmer-range",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "kmers"
                  },
                  "value": 0
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "kmers"
                      },
                      "value": 2
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "kmers"
                      },
                      "value": 10
                    }
                  ]
                }
              ]
            },
            "doc": "Choose zero for the default or a kmer length from 2 through 10.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "kmers"
              }
            }
          },
          {
            "key": "worker-count",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Zero leaves the native setting unset. An explicit worker count must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "one-grouping",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "nogroup"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "expgroup"
                    }
                  }
                }
              ]
            },
            "doc": "The native program rejects --nogroup together with --expgroup.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ]
          },
          {
            "key": "stream-token",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "stream_operand"
                },
                "value": ""
              }
            },
            "doc": "Supply the stdin token or a nonempty named stdin operand.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "stream_operand"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "read-stream",
            "label": "Analyze a finite FASTQ stream",
            "doc": "Supply a local FASTQ as finite stdin and pass the FastQC stream token as the only positional operand.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The selected finite FASTQ file supplies native standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "stream_operand"
              },
              {
                "input": "outdir"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "casava"
              },
              {
                "input": "nofilter"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "stream_operand"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read four records from stdin and collect stdin_fastqc.html and its ZIP.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "label",
                "doc": "Name the stream lane. The output stem is lane_fastqc.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin:lane"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "archive",
                "doc": "Extract the named stream report and remove the completed ZIP.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin:lane"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "extract"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "delete"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "settings",
                "doc": "Configure HTML plots and named references for the neutral control read stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "control.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin:control"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "limits"
                    },
                    "value": {
                      "class": "File",
                      "location": "kmer-limits.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "kmers"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "adapters"
                    },
                    "value": {
                      "class": "File",
                      "location": "adapters.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "contaminants"
                    },
                    "value": {
                      "class": "File",
                      "location": "contaminants.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "svg"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "extract"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-read-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_operand"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ]
          },
          {
            "key": "flagged-stream",
            "label": "Account for vendor flags on one stream",
            "doc": "With a single Casava-formatted stream, inspect vendor filtering in Basic Statistics.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The selected finite FASTQ file supplies native standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "stream_operand"
              },
              {
                "input": "outdir"
              },
              {
                "input": "casava"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "nofilter"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "stream_operand"
              },
              {
                "input": "outdir"
              },
              {
                "input": "casava"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep one ordinary read and record one vendor-filtered read in the first chunk.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample_S1_L001_R1_001.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin:chunk"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "casava"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "all-reads",
                "doc": "Count both reads from that same chunk.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample_S1_L001_R1_001.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin:chunk"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "casava"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nofilter"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-flagged-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stream_source"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stream_operand"
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "casava"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The analysis writes reports to files. Some modes also print grouping or status text to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for progress, skipped input and analysis errors. An unreadable filename can be skipped with exit zero. Verify each expected report.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ]
          },
          {
            "key": "html",
            "label": "QC HTML",
            "doc": "One HTML per successfully processed input or sample group. A WARN or FAIL module grade can occur in a successfully generated report.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ]
          },
          {
            "key": "data",
            "label": "QC tables and summary",
            "doc": "Use Basic Statistics in fastqc_data.txt for Total Sequences, Total Bases and Sequences flagged as poor quality. summary.txt lists module grades. Casava groups can show the first chunk in Basic Statistics and a group name in summary.txt.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ]
          },
          {
            "key": "archive",
            "label": "ZIP and extracted files",
            "doc": "By default the tested CLI writes a ZIP. --extract adds a tree, and --extract --delete keeps that tree and the top-level HTML.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/FastQFile/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/stream-casava-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream_source.path)",
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#nano",
      "class": "CommandLineTool",
      "label": "Group basecalled Nanopore FAST5 inputs",
      "doc": "The pinned linux/amd64 build reads supported basecalled FAST5 files. Supply files or directories, including FAST5s directly in an immediate child directory. Inspect the actual report stem, which can follow the first file of a group. The linux/arm64 image lacks a compatible native HDF5 reader.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc",
        "--nano"
      ],
      "inputs": [
        {
          "id": "directories",
          "label": "FAST5 directories",
          "type": [
            "null",
            {
              "type": "array",
              "items": "Directory"
            }
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 85,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Collect related .fast5 files from named directories.\nValue: One or more directory paths supplied as separate positional words.\nIf omitted: No operands from this field are added.\nConditions: Use the linux/amd64 release and supply directories, files, or both.\nExample: Pass the signals directory."
        },
        {
          "id": "files",
          "label": "Named FAST5 files",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 90,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply separate basecalled FAST5 file operands.\nValue: One or more file paths supplied as separate positional words.\nIf omitted: No operands from this field are added.\nConditions: Group names depend on the basenames. Files and directories may be mixed.\nExample: Pass neutral_lane_run_read_1.fast5 as a separate file."
        },
        {
          "id": "outdir",
          "label": "Existing report directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where FastQC writes reports.\nValue: An existing writable directory inside the runtime. Use . for the CWL job directory.\nIf omitted: Named inputs write beside the input. A named stdin stream writes in the working directory.\nConditions: FastQC does not create the directory. Use an explicit writable destination for staged or read-only data.\nExample: Pass --outdir ..",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir",
            "short": "-o"
          }
        },
        {
          "id": "extract",
          "label": "Extract the ZIP",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--extract"
          },
          "doc": "Purpose: Write a directory containing the report data, summary, graphs and the report HTML.\nValue: A switch taking no value.\nIf omitted: The command-line run keeps the HTML and ZIP in the tested release.\nConditions: The extracted directory takes the report stem. To remove the generated ZIP as well, select --delete.\nExample: Enable --extract.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extract"
          }
        },
        {
          "id": "noextract",
          "label": "Keep the ZIP packed",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--noextract"
          },
          "doc": "Purpose: Explicitly suppress creation of an extracted report directory.\nValue: A switch taking no value.\nIf omitted: With no extraction switch the tested CLI writes an HTML file and a ZIP.\nConditions: The last extraction switch wins in the native command. In this form --noextract is emitted after --extract.\nExample: Enable --noextract.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noextract"
          }
        },
        {
          "id": "delete",
          "label": "Remove the extracted ZIP",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--delete"
          },
          "doc": "Purpose: Remove this job's newly created ZIP after extraction.\nValue: A switch taking no value.\nIf omitted: The generated ZIP is retained.\nConditions: --extract --delete retains the HTML and the extracted tree. --delete alone and --noextract --delete both retain the ZIP in this release.\nExample: Enable --delete.",
          "taffish:cli": {
            "origin": "local",
            "long": "--delete"
          }
        },
        {
          "id": "threads",
          "label": "Concurrent input files",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the maximum number of files processed concurrently.\nValue: A positive integer for an explicit worker count. Zero leaves the setting unset in this launcher.\nIf omitted: The single-file JVM starts with the base heap setting.\nConditions: The launcher requests a JVM heap of memory times threads in MB. This option parallelizes files.\nExample: Pass --threads 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "memory",
          "label": "Base memory per file",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--memory"
          },
          "doc": "Purpose: Set the base Java heap budget used for each concurrent file.\nValue: An integer in MB from 100 through 10000. Zero selects the default.\nIf omitted: The Perl launcher uses 512 MB.\nConditions: With --threads 2 and --memory 128 the JVM reported 256 MiB. The 250 MB wording alongside --threads in the printed help differs from this release's launcher.\nExample: Pass --memory 128.",
          "taffish:cli": {
            "origin": "local",
            "long": "--memory"
          }
        },
        {
          "id": "svg",
          "label": "Embed SVG plots",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--svg"
          },
          "doc": "Purpose: Use SVG for report plot images embedded in the HTML.\nValue: A switch taking no value.\nIf omitted: The HTML embeds PNG plots and icons.\nConditions: The ZIP's Images directory also contains SVGs in default runs. Inspect the image media types in HTML to identify the requested rendering mode.\nExample: Enable --svg.",
          "taffish:cli": {
            "origin": "local",
            "long": "--svg"
          }
        },
        {
          "id": "nogroup",
          "label": "Show individual base positions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--nogroup"
          },
          "doc": "Purpose: Show per-base results at individual read positions.\nValue: A switch taking no value.\nIf omitted: FastQC chooses position groups for longer reads.\nConditions: Choose one grouping strategy. Combining --nogroup and --expgroup is rejected.\nExample: Enable --nogroup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nogroup"
          }
        },
        {
          "id": "expgroup",
          "label": "Use exponential position groups",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--expgroup"
          },
          "doc": "Purpose: Use progressively wider base-position intervals on longer reads.\nValue: A switch taking no value.\nIf omitted: The normal grouping algorithm chooses the intervals.\nConditions: --nogroup is incompatible. The intervals may coincide at short lengths. Inspect the first column of Per base sequence quality.\nExample: Enable --expgroup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--expgroup"
          }
        },
        {
          "id": "min_length",
          "label": "Display length for grouping",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--min_length"
          },
          "doc": "Purpose: Set an artificial minimum length used to build positional groups.\nValue: A length in bases. The launcher treats zero as unset.\nIf omitted: Grouping uses the observed data.\nConditions: The example uses the observed maximum. Some requested display lengths leave the report incomplete in this release. Check the exit status and the ZIP before using a report.\nExample: Pass --min_length 180.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length"
          }
        },
        {
          "id": "dup_length",
          "label": "Prefix for duplicate detection",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--dup_length"
          },
          "doc": "Purpose: Limit the part of each read used to identify duplicate and overrepresented sequences.\nValue: A positive number of leading bases. Zero leaves the native setting unset.\nIf omitted: FastQC uses its standard duplicate-key behavior.\nConditions: A shorter common prefix can group reads with different tails. Read the deduplicated percentage in Sequence Duplication Levels.\nExample: Pass --dup_length 12.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dup_length"
          }
        },
        {
          "id": "adapters",
          "label": "Adapter list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--adapters",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the named sequences used by the Adapter Content module.\nValue: A text file with an adapter name, a tab and its sequence per entry. Lines beginning with # are comments.\nIf omitted: Uses the packaged adapter list.\nConditions: Pass a readable file. Its adapter names appear in the module table.\nExample: Select adapters.txt for --adapters.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapters",
            "short": "-a"
          }
        },
        {
          "id": "contaminants",
          "label": "Contaminant reference list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--contaminants",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Label matches in the Overrepresented sequences module using a custom reference list.\nValue: A readable tab-separated text file of names and sequences. Lines beginning with # are comments.\nIf omitted: Uses the packaged contaminant list.\nConditions: Spell this option --contaminants. The printed -c abbreviation is ambiguous in the released parser.\nExample: Select contaminants.txt for --contaminants.",
          "taffish:cli": {
            "origin": "local",
            "long": "--contaminants"
          }
        },
        {
          "id": "limits",
          "label": "Module limits file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 17,
            "prefix": "--limits",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply FastQC's module status thresholds and inclusion settings.\nValue: A readable text file in the format of Configuration/limits.txt, using module, setting and value columns.\nIf omitted: Uses the packaged limits file. Its Kmer Content module is disabled.\nConditions: The supplied example enables Kmer Content. Check the module's presence in fastqc_data.txt.\nExample: Select kmer-limits.txt for --limits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--limits",
            "short": "-l"
          }
        },
        {
          "id": "kmers",
          "label": "Length for the Kmer Content module",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--kmers"
          },
          "doc": "Purpose: Select the word length used when FastQC computes Kmer Content.\nValue: An integer from 2 to 10. Zero leaves the native setting unset.\nIf omitted: The native help specifies 7.\nConditions: The packaged limits disable this module. Supply a limits file that enables it to obtain the table.\nExample: Pass --kmers 5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmers",
            "short": "-k"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress ordinary analysis progress messages.\nValue: A switch taking no value.\nIf omitted: Started, progress and completion diagnostics may appear on stderr.\nConditions: Diagnostics for unreadable inputs can still appear. Verify the expected reports.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "dir",
          "label": "Temporary-file directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose a writable in-container directory for temporary files.\nValue: An existing directory path inside the runtime.\nIf omitted: Uses Java's system temporary directory.\nConditions: Use the full --dir spelling. The printed -d abbreviation is ambiguous in the released parser.\nExample: Pass --dir /tmp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir"
          }
        },
        {
          "id": "java",
          "label": "Java interpreter path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--java",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the Java interpreter inside the container.\nValue: A path to the available Java executable.\nIf omitted: The packaged launcher uses java from PATH.\nConditions: An explicit path is reported on stderr. The example uses the JVM included in the pinned image.\nExample: Pass --java /usr/bin/java.",
          "taffish:cli": {
            "origin": "local",
            "long": "--java",
            "short": "-j"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The analysis writes reports to files. Some modes also print grouping or status text to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Inspect stderr for progress, skipped input and analysis errors. An unreadable filename can be skipped with exit zero. Verify each expected report.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "html_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Per-sample HTML reports",
          "doc": "Open these HTML files to review the enabled quality modules. Verify one report per intended input or grouped sample.",
          "outputBinding": {
            "glob": [
              "*_fastqc.html",
              "*/*_fastqc.html"
            ]
          }
        },
        {
          "id": "zip_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "FastQC result archives",
          "doc": "Read the report's fastqc_data.txt for module tables and summary.txt for statuses. A successful extract-and-delete run removes its generated ZIP.",
          "outputBinding": {
            "glob": [
              "*_fastqc.zip",
              "*/*_fastqc.zip"
            ]
          }
        },
        {
          "id": "extracted_reports",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Extracted report directories",
          "doc": "When extraction is requested, inspect fastqc_data.txt, summary.txt, the report HTML and its image files here.",
          "outputBinding": {
            "glob": [
              "*_fastqc",
              "*/*_fastqc"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The analysis writes reports to files. Some modes also print grouping or status text to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for progress, skipped input and analysis errors. An unreadable filename can be skipped with exit zero. Verify each expected report."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Automatic collection covers standard report names at the job root or one subdirectory below it. Reports beside external staged inputs, in deeper directories or at external paths need separate retrieval."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Fixed release on artificial read data. Report formats, input accounting and native diagnostics were checked. FAST5 interpretation was verified on linux/amd64."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "directories"
              },
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "memory-range",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "memory"
                  },
                  "value": 0
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "memory"
                      },
                      "value": 100
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "memory"
                      },
                      "value": 10000
                    }
                  ]
                }
              ]
            },
            "doc": "Base memory is zero for the default, or between 100 and 10000 MB.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "memory"
              }
            }
          },
          {
            "key": "kmer-range",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "kmers"
                  },
                  "value": 0
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "kmers"
                      },
                      "value": 2
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "kmers"
                      },
                      "value": 10
                    }
                  ]
                }
              ]
            },
            "doc": "Choose zero for the default or a kmer length from 2 through 10.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "kmers"
              }
            }
          },
          {
            "key": "worker-count",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Zero leaves the native setting unset. An explicit worker count must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "one-grouping",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "nogroup"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "expgroup"
                    }
                  }
                }
              ]
            },
            "doc": "The native program rejects --nogroup together with --expgroup.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ]
          },
          {
            "key": "signal-inputs",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "directories"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "directories"
                      },
                      "min": 1
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "files"
                      },
                      "min": 1
                    }
                  ]
                }
              ]
            },
            "doc": "Supply a directory, named FAST5 files, or both.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "directory",
            "label": "Group basecalled FAST5 files in a directory",
            "doc": "Use the Linux amd64 image for this release. Supply a directory containing basecalled FAST5 files with compatible group names.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "outdir"
              },
              {
                "input": "directories"
              },
              {
                "input": "files"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "outdir"
              },
              {
                "input": "directories"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read one FAST5 at the root and another in its child directory. The grouped report counts two sequences and 84 bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "directories"
                    },
                    "value": [
                      {
                        "class": "Directory",
                        "location": "signals"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "save-tree",
                "doc": "Extract the grouped HTML report and its data files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "directories"
                    },
                    "value": [
                      {
                        "class": "Directory",
                        "location": "signals"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "extract"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-directory",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "directories"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "directories"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ]
          },
          {
            "key": "file-list",
            "label": "Group named FAST5 inputs",
            "doc": "Supply named files to the same native --nano mode. Group assignment uses the original basenames.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "outdir"
              },
              {
                "input": "files"
              },
              {
                "input": "directories"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "outdir"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass two FAST5 paths as separate operands. Inspect the group data and filename.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "signals/neutral_lane_run_read_1.fast5"
                      },
                      {
                        "class": "File",
                        "location": "signals/child/neutral_lane_run_read_2.fast5"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "files"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ]
          },
          {
            "key": "mixed",
            "label": "Combine directory and file operands",
            "doc": "A run can group records from both a supplied directory and a distinct named FAST5. Inspect the report's actual filename.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "outdir"
              },
              {
                "input": "directories"
              },
              {
                "input": "files"
              },
              {
                "input": "extract"
              },
              {
                "input": "noextract"
              },
              {
                "input": "delete"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "svg"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "expgroup"
              },
              {
                "input": "min_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "kmers"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              }
            ],
            "common": [
              {
                "input": "outdir"
              },
              {
                "input": "directories"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass the child directory and the other root file. The report contains two reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "directories"
                    },
                    "value": [
                      {
                        "class": "Directory",
                        "location": "signals/child"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "signals/neutral_lane_run_read_1.fast5"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mixed",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "directories"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "directories"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
                  "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The analysis writes reports to files. Some modes also print grouping or status text to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for progress, skipped input and analysis errors. An unreadable filename can be skipped with exit zero. Verify each expected report.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ]
          },
          {
            "key": "html",
            "label": "QC HTML",
            "doc": "One HTML per successfully processed input or sample group. A WARN or FAIL module grade can occur in a successfully generated report.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ]
          },
          {
            "key": "data",
            "label": "QC tables and summary",
            "doc": "Use Basic Statistics in fastqc_data.txt for Total Sequences, Total Bases and Sequences flagged as poor quality. summary.txt lists module grades. Casava groups can show the first chunk in Basic Statistics and a group name in summary.txt.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ]
          },
          {
            "key": "archive",
            "label": "ZIP and extracted files",
            "doc": "By default the tested CLI writes a ZIP. --extract adds a tree, and --extract --delete keeps that tree and the top-level HTML.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source/image/fastqc",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/alias-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/Fast5File/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/source-01/NanoporeBasename/stdout",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/native-01/nano-dir-arm64/stderr",
              "../../../../../../logs/bio/tools/fastqc/0.12.1-r1/rev-1/extended-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr",
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    }
  ]
}
