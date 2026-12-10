{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged package provides fastp, upstream parallel.py, and the packaging-owned fastp-report-offline converter. The native dispatcher also offers help, version and a self-test. Source, help and actual runs establish these public entry points.",
  "taffish:app": {
    "repository": "https://github.com/taffish/fastp",
    "name": "fastp",
    "version": "1.4.0-r1",
    "command": "taf-fastp"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a fastp task",
      "doc": "Open the package guide. Choose file processing for one or two mate files, stdin for a finite stream, batch processing for a directory, or offline conversion for an existing fastp HTML report. The wrapper's -h displays this guide. The native -h takes an HTML output path. For file input the wrapper accepts an explicit fastp command, an initial -i option, or -- followed by the native options.",
      "baseCommand": [
        "taf-fastp",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The tagged packaging guide is printed on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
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
          "doc": "The tagged packaging guide is printed on stdout."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#file",
            "#stdin",
            "#batch",
            "#report-offline",
            "#report-offline-help",
            "#tool-help",
            "#tool-version",
            "#batch-help",
            "#batch-version",
            "#self-test",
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
            "label": "Choose a fastp task",
            "doc": "Open the package guide. Choose file processing for one or two mate files, stdin for a finite stream, batch processing for a directory, or offline conversion for an existing fastp HTML report. The wrapper's -h displays this guide. The native -h takes an HTML output path. For file input the wrapper accepts an explicit fastp command, an initial -i option, or -- followed by the native options.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This invocation consumes no standard input."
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
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Open the package guide. Choose file processing for one or two mate files, stdin for a finite stream, batch processing for a directory, or offline conversion for an existing fastp HTML report. The wrapper's -h displays this guide. The native -h takes an HTML output path. For file input the wrapper accepts an explicit fastp command, an initial -i option, or -- followed by the native options.",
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
            "doc": "The tagged packaging guide is printed on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A successful guide query leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json"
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
      "label": "Read the packaging version",
      "doc": "Use the wrapper without starting the native program.",
      "baseCommand": [
        "taf-fastp",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read fastp 1.4.0-r1 and its repository in the wrapper version report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "A successful query leaves stderr empty.",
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
          "doc": "Read fastp 1.4.0-r1 and its repository in the wrapper version report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A successful query leaves stderr empty."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the packaging version",
            "doc": "Use the wrapper without starting the native program.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This invocation consumes no standard input."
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
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/host-version/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the wrapper without starting the native program.",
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
            "doc": "Read fastp 1.4.0-r1 and its repository in the wrapper version report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/host-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A successful query leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/host-version/stdout"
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
      "label": "Preview the default launcher",
      "doc": "Compile the default wrapper invocation and inspect the selected backend and image. To preview native options on the CLI, use --compile fastp followed by those options. A -- immediately after --compile appears as a literal native argument in the preview. Direct execution consumes that leading wrapper separator.",
      "baseCommand": [
        "taf-fastp",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The generated runner shell is printed on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Inspect stderr if compilation fails.",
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
          "doc": "The generated runner shell is printed on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr if compilation fails."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Preview the default launcher",
            "doc": "Compile the default wrapper invocation and inspect the selected backend and image. To preview native options on the CLI, use --compile fastp followed by those options. A -- immediately after --compile appears as a literal native argument in the preview. Direct execution consumes that leading wrapper separator.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This invocation consumes no standard input."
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
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/compile-docker-default/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compile the default wrapper invocation and inspect the selected backend and image. To preview native options on the CLI, use --compile fastp followed by those options. A -- immediately after --compile appears as a literal native argument in the preview. Direct execution consumes that leading wrapper separator.",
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
            "doc": "The generated runner shell is printed on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/compile-docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr if compilation fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/compile-docker-default/stdout"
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
      "label": "Read native fastp help",
      "doc": "List options from the released executable. -? is also a help switch. The bare native executable sends its version and usage to stderr.",
      "baseCommand": [
        "taf-fastp",
        "fastp",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native option usage is printed on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The explicit --help query leaves stderr empty.",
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
          "doc": "Native option usage is printed on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The explicit --help query leaves stderr empty."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read native fastp help",
            "doc": "List options from the released executable. -? is also a help switch. The bare native executable sends its version and usage to stderr.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This invocation consumes no standard input."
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
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "List options from the released executable. -? is also a help switch. The bare native executable sends its version and usage to stderr.",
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
            "doc": "Native option usage is printed on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The explicit --help query leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout"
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
      "label": "Read the fastp version",
      "doc": "Query the native upstream version. -v has the same meaning when used alone.",
      "baseCommand": [
        "taf-fastp",
        "fastp",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native version line is fastp 1.4.0.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "A successful query leaves stderr empty.",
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
          "doc": "The native version line is fastp 1.4.0."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A successful query leaves stderr empty."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the fastp version",
            "doc": "Query the native upstream version. -v has the same meaning when used alone.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This invocation consumes no standard input."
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
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-version/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Query the native upstream version. -v has the same meaning when used alone.",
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
            "doc": "The native version line is fastp 1.4.0.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A successful query leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-version/stdout"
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
      "id": "#batch-help",
      "class": "CommandLineTool",
      "label": "Read directory-driver help",
      "doc": "Inspect the batch driver's own options. Both -h and --help show this usage.",
      "baseCommand": [
        "taf-fastp",
        "parallel.py",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The driver usage is printed on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "A successful query leaves stderr empty.",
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
          "doc": "The driver usage is printed on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A successful query leaves stderr empty."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read directory-driver help",
            "doc": "Inspect the batch driver's own options. Both -h and --help show this usage.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This invocation consumes no standard input."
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
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-long-help/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the batch driver's own options. Both -h and --help show this usage.",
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
            "doc": "The driver usage is printed on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-long-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A successful query leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-long-help/stdout"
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
      "id": "#batch-version",
      "class": "CommandLineTool",
      "label": "Read the batch driver version",
      "doc": "Read the version embedded in the upstream Python driver.",
      "baseCommand": [
        "taf-fastp",
        "parallel.py",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The driver prints 0.0.1 on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "A successful query leaves stderr empty.",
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
          "doc": "The driver prints 0.0.1 on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A successful query leaves stderr empty."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the batch driver version",
            "doc": "Read the version embedded in the upstream Python driver.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This invocation consumes no standard input."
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
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-01/parallel-version/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the version embedded in the upstream Python driver.",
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
            "doc": "The driver prints 0.0.1 on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-01/parallel-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A successful query leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-01/parallel-version/stdout"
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
      "id": "#self-test",
      "class": "CommandLineTool",
      "label": "Run the upstream self-test",
      "doc": "Start in a working directory with the upstream testdata tree, including testdata/R1.fq from this release. A CWL runner must make that tree available at the same relative location. The test takes no filename argument.",
      "baseCommand": [
        "taf-fastp",
        "fastp",
        "test"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the individual test outcomes and the final ALL PASSED or FAILED line.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "A missing testdata/R1.fq stops this build with an error.",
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
          "doc": "Inspect the individual test outcomes and the final ALL PASSED or FAILED line."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A missing testdata/R1.fq stops this build with an error."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "The upstream self-test reads a fixed relative fixture path. The current profile does not stage files at an arbitrary initial working-directory path. Prepare the original fixture tree in that directory or supply an equivalent read-only runtime mount."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Run the upstream self-test",
            "doc": "Start in a working directory with the upstream testdata tree, including testdata/R1.fq from this release. A CWL runner must make that tree available at the same relative location. The test takes no filename argument.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This invocation consumes no standard input."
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
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-01/self-test-with-data/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start in a working directory with the upstream testdata tree, including testdata/R1.fq from this release. A CWL runner must make that tree available at the same relative location. The test takes no filename argument.",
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
            "doc": "Inspect the individual test outcomes and the final ALL PASSED or FAILED line.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-01/self-test-with-data/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A missing testdata/R1.fq stops this build with an error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-01/self-test-with-data/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#report-offline-help",
      "class": "CommandLineTool",
      "label": "Read the offline converter help",
      "doc": "Read the two positional paths required by the package's HTML converter. The -h spelling gives the same help.",
      "baseCommand": [
        "taf-fastp",
        "fastp-report-offline",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The usage, input and output descriptions appear on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "A successful help query leaves stderr empty.",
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
          "doc": "The usage, input and output descriptions appear on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A successful help query leaves stderr empty."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout"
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
            "label": "Read the offline converter help",
            "doc": "Read the two positional paths required by the package's HTML converter. The -h spelling gives the same help.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This invocation consumes no standard input."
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
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/result.json"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the two positional paths required by the package's HTML converter. The -h spelling gives the same help.",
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
            "doc": "The usage, input and output descriptions appear on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A successful help query leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/result.json"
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
      "id": "#report-offline",
      "class": "CommandLineTool",
      "label": "Make a new offline HTML report",
      "doc": "Select an original single-sample fastp report or parallel.py's overall.html. The converter embeds the image's verified chart assets and license notices in a new HTML file. It leaves the original and analysis data intact.",
      "baseCommand": [
        "taf-fastp",
        "fastp-report-offline"
      ],
      "inputs": [
        {
          "id": "input_html",
          "label": "Original report",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the original HTML report whose browser assets should be embedded.\nValue: One original UTF-8 HTML file generated by this fastp package or its parallel.py driver.\nIf omitted: This positional argument is required.\nConditions: Use the original template. An already converted HTML document is rejected.\nExample: Select sample-report.html or overall.html."
        },
        {
          "id": "output_path",
          "label": "New HTML path",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create the converted HTML at this path.\nValue: A new filename in a writable existing directory. Use a relative name in the CWL job for automatic collection.\nIf omitted: This positional argument is required.\nConditions: Use a different, previously unused path. The parent directory must exist. Preserve relative links when moving an aggregate report.\nExample: Write offline.html next to the original when its sample links need to resolve."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the path of the new HTML file on success.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read conversion or filesystem errors on stderr. Existing output and already converted input are rejected.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "offline_html",
          "type": "File",
          "label": "Offline report",
          "doc": "The single new HTML file, with verified chart assets and license notes embedded. Relative sample links still refer to separate reports.",
          "outputBinding": {
            "glob": "$(inputs.output_path)"
          }
        }
      ],
      "taffish:streams": {
        "stdout": {
          "role": "mixed",
          "doc": "Print the path of the new HTML file on success."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read conversion or filesystem errors on stderr. Existing output and already converted input are rejected."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "For automatic CWL collection select a new path inside the job directory. Absolute or external output locations require manual retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Original sample and aggregate HTML, unchanged analysis data and links, embedded assets and expected destination errors on ARM64."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-01/result.json"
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
                "input": "input_html"
              },
              {
                "input": "output_path"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "sample",
            "label": "Convert a sample report",
            "doc": "Convert an original fastp sample report to a new HTML file with embedded chart code. Open that new copy to view the sample charts offline.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_html"
              },
              {
                "input": "output_path"
              }
            ],
            "common": [
              {
                "input": "input_html"
              },
              {
                "input": "output_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Convert an original fastp sample report to a new HTML file with embedded chart code. Open that new copy to view the sample charts offline.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_html"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample-report.html"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "offline.html"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sample",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_html"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_path"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "output_path"
                        },
                        "value": ""
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/fastp-report-offline.py",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/report-assets.lock",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "offline"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/fastp-report-offline.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/report-assets.lock",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-01/result.json"
            ]
          },
          {
            "key": "aggregate",
            "label": "Convert a directory summary",
            "doc": "Convert parallel.py's original overall.html. Keep the converted aggregate alongside the sample reports for its existing View links. Convert individual sample reports separately if their own chart assets must be embedded.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_html"
              },
              {
                "input": "output_path"
              }
            ],
            "common": [
              {
                "input": "input_html"
              },
              {
                "input": "output_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Convert parallel.py's original overall.html. Keep the converted aggregate alongside the sample reports for its existing View links. Convert individual sample reports separately if their own chart assets must be embedded.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_html"
                    },
                    "value": {
                      "class": "File",
                      "location": "overall.html"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "overall-offline.html"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-aggregate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_html"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_path"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "output_path"
                        },
                        "value": ""
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/fastp-report-offline.py",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/report-assets.lock",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "offline"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/fastp-report-offline.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/report-assets.lock",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the path of the new HTML file on success.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/fastp-report-offline.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/report-assets.lock",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read conversion or filesystem errors on stderr. Existing output and already converted input are rejected.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/fastp-report-offline.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/report-assets.lock",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-01/result.json"
            ]
          },
          {
            "key": "offline",
            "label": "Offline HTML",
            "doc": "The output path contains the converted report. In an aggregate, the original per-sample View links still point to separate HTML files.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/fastp-report-offline.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-source-01/report-assets.lock",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/report-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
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
      "id": "#file",
      "class": "CommandLineTool",
      "label": "Preprocess FASTQ files",
      "doc": "Select single-end, separate mate files or one interleaved FASTQ. For gzip and BGZF, use a .gz filename. The reader identifies BGZF from its header. Adapter pre-evaluation requires an ordinary file for each supplied mate. Standard input skips this pass. The JSON summary counts input ends for ordinary paired input. A merged output record represents one pair, and filtering_result.passed_filter_reads can count both contributing ends. For deduplication compare summary.after_filtering.total_reads with the retained FASTQ. Orphan and failed FASTQ files have separate records. Use separate writable names for data and reports. With no read output selected, the default reports are fastp.json and fastp.html.",
      "baseCommand": [
        "taf-fastp",
        "fastp"
      ],
      "inputs": [
        {
          "id": "in1",
          "label": "Read 1 FASTQ",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--in1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read single-end records, mate 1, or alternating mates from this file.\nValue: One local FASTQ. A .gz filename selects compressed input. Its header distinguishes ordinary gzip from blocked gzip (BGZF).\nIf omitted: File processing needs an input. The stream form instead supplies finite stdin.\nConditions: Use --in2 for a separate mate file or --interleaved_in for alternating records in this one.\nExample: Pass --in1 reads.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in1",
            "short": "-i"
          }
        },
        {
          "id": "out1",
          "label": "Read 1 output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--out1",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write passing single-end or first-mate records.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: Reports can be generated without writing clean FASTQ.\nConditions: For separate passing pairs also set --out2. Streaming ignores this filename. In merge mode a lone --out1 can name the merged file.\nExample: Pass --out1 clean.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out1",
            "short": "-o"
          }
        },
        {
          "id": "in2",
          "label": "Read 2 FASTQ",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--in2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Match the second read of each pair to the corresponding record in read 1.\nValue: One local FASTQ in matching pair order. For gzip or BGZF input, use a .gz filename.\nIf omitted: The input is single-end unless interleaving is selected.\nConditions: Use with a separate --in1 file. The interleaved input mode rejects a second file.\nExample: Pass --in2 R2.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in2",
            "short": "-I"
          }
        },
        {
          "id": "out2",
          "label": "Read 2 output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--out2",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write passing second mates in pair order.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: With no read destinations the tool can report only.\nConditions: For ordinary paired output set both destinations to different names. Streaming ignores this filename.\nExample: Pass --out2 clean_R2.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out2",
            "short": "-O"
          }
        },
        {
          "id": "unpaired1",
          "label": "Surviving mate 1",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--unpaired1",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep first mates whose second mate failed filtering.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: These surviving reads are discarded.\nConditions: Applies to paired reads. Split mode and --include_unmerged merging ignore this separate stream.\nExample: Pass --unpaired1 orphans_R1.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unpaired1"
          }
        },
        {
          "id": "unpaired2",
          "label": "Surviving mate 2",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--unpaired2",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep second mates whose first mate failed filtering.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: Uses --unpaired1 when that file is set. Otherwise the surviving mates are discarded.\nConditions: Set both orphan paths to the same name to combine them. Use a separate name from the paired destinations.\nExample: Pass --unpaired2 orphans_R2.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unpaired2"
          }
        },
        {
          "id": "overlapped_out",
          "label": "Exactly matching overlaps",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--overlapped_out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write aligned overlap segments with no base mismatches for paired inputs.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: No separate overlap FASTQ is written.\nConditions: This output can contain segments from pairs that do not appear in the clean paired files.\nExample: Pass --overlapped_out overlaps.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overlapped_out"
          }
        },
        {
          "id": "failed_out",
          "label": "Failed reads",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--failed_out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep failed FASTQ records with a reason appended to the read name.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: Failed records are discarded.\nConditions: The retained mates and reasons depend on the selected paired/orphan outputs. Use a distinct filename.\nExample: Pass --failed_out failed.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--failed_out"
          }
        },
        {
          "id": "merge",
          "label": "Merge overlapping pairs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--merge"
          },
          "doc": "Purpose: Combine overlapping paired reads and apply overlap correction.\nValue: Enable this switch without an operand.\nIf omitted: Reads stay separate.\nConditions: Supply paired input and choose a merged file or stdout. With both, the merged FASTQ goes to the file. A lone --out1 is supported by the compatibility path. Splitting is incompatible.\nExample: Enable --merge.",
          "taffish:cli": {
            "origin": "local",
            "long": "--merge",
            "short": "-m"
          }
        },
        {
          "id": "merged_out",
          "label": "Merged FASTQ",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--merged_out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write combined records from overlapping mates.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: Use --stdout for merged reads or use the lone --out1 compatibility path.\nConditions: Effective with --merge. Use a filename distinct from other FASTQ outputs. With both --merged_out and --stdout, read this named file. The tested stdout stream was empty.\nExample: Pass --merged_out merged.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--merged_out"
          }
        },
        {
          "id": "include_unmerged",
          "label": "Include unmerged reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--include_unmerged"
          },
          "doc": "Purpose: Add passing unmerged or unpaired reads to the merged destination.\nValue: Enable this switch without an operand.\nIf omitted: Only successful merges go to the merged destination.\nConditions: In merge mode this suppresses separate --out1, --out2 and orphan files. Inspect record names and lengths to distinguish products.\nExample: Enable --include_unmerged.",
          "taffish:cli": {
            "origin": "local",
            "long": "--include_unmerged"
          }
        },
        {
          "id": "phred64",
          "label": "Phred+64 input",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--phred64"
          },
          "doc": "Purpose: Decode qualities with the Phred+64 offset and write Phred+33 qualities.\nValue: Enable this switch without an operand.\nIf omitted: Reads use the Phred+33 offset.\nConditions: Select this only for input already encoded as Phred+64.\nExample: Enable --phred64.",
          "taffish:cli": {
            "origin": "local",
            "long": "--phred64",
            "short": "-6"
          }
        },
        {
          "id": "compression",
          "label": "Gzip compression level",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--compression"
          },
          "doc": "Purpose: Set the compression level for gzipped FASTQ output.\nValue: Integer from 1 (fastest) to 9 (smallest).\nIf omitted: The native level is 4.\nConditions: Affects gzipped files. Streamed FASTQ is uncompressed.\nExample: Pass --compression 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compression",
            "short": "-z"
          }
        },
        {
          "id": "stdout",
          "label": "Stream clean FASTQ",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--stdout"
          },
          "doc": "Purpose: Send passing single-end, interleaved paired, or merged FASTQ to stdout.\nValue: Enable this switch without an operand.\nIf omitted: Reads go to the named destinations, if supplied.\nConditions: The program ignores ordinary --out1 and --out2. In merge mode leave --merged_out unset to send merged records to stdout. With both destinations the file receives the records. Splitting is incompatible with streaming.\nExample: Enable --stdout.",
          "taffish:cli": {
            "origin": "local",
            "long": "--stdout"
          }
        },
        {
          "id": "interleaved_in",
          "label": "Interleaved pairs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--interleaved_in"
          },
          "doc": "Purpose: Treat alternating records as the first and second mates.\nValue: Enable this switch without an operand.\nIf omitted: One input is treated as single-end.\nConditions: Use one input file or stream with alternating mates. A separately supplied --in2 is rejected.\nExample: Enable --interleaved_in.",
          "taffish:cli": {
            "origin": "local",
            "long": "--interleaved_in"
          }
        },
        {
          "id": "reads_to_process",
          "label": "Input record limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--reads_to_process"
          },
          "doc": "Purpose: Stop after the requested number of single reads or pairs.\nValue: Nonnegative integer. Zero processes the whole input.\nIf omitted: All reads or pairs are processed.\nConditions: The limit counts pairs for paired input, while the ordinary summary counts individual ends.\nExample: Pass --reads_to_process 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads_to_process"
          }
        },
        {
          "id": "dont_overwrite",
          "label": "Protect existing outputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--dont_overwrite"
          },
          "doc": "Purpose: Check the requested output and report names before writing.\nValue: Enable this switch without an operand.\nIf omitted: Existing output files may be replaced.\nConditions: The check includes the default fastp.json and fastp.html. Use a fresh output directory for split parts.\nExample: Enable --dont_overwrite.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dont_overwrite"
          }
        },
        {
          "id": "fix_mgi_id",
          "label": "Normalize MGI identifiers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--fix_mgi_id"
          },
          "doc": "Purpose: Rewrite supported MGI-style read identifiers for downstream name compatibility.\nValue: Enable this switch without an operand.\nIf omitted: Read identifiers keep their input form.\nConditions: Relevant to MGI-formatted headers. Other optional naming operations, including UMI tagging, have separate effects.\nExample: Enable --fix_mgi_id.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fix_mgi_id"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Emit extra processing progress on stderr.\nValue: Enable this switch without an operand.\nIf omitted: Normal diagnostic summaries are written.\nConditions: The extra progress messages are periodic. A tiny input can finish before a periodic message is emitted.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-V"
          }
        },
        {
          "id": "disable_adapter_trimming",
          "label": "Disable adapter trimming",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--disable_adapter_trimming"
          },
          "doc": "Purpose: Turn off native adapter trimming.\nValue: Enable this switch without an operand.\nIf omitted: Adapter trimming is enabled.\nConditions: Fixed-end trimming and the independent quality filters still follow their own settings.\nExample: Enable --disable_adapter_trimming.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable_adapter_trimming",
            "short": "-A"
          }
        },
        {
          "id": "adapter_sequence",
          "label": "Read 1 adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--adapter_sequence",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Specify the known adapter to trim from the first mate.\nValue: The literal auto or an uppercase A/C/G/T sequence of at least four bases.\nIf omitted: File-based single-end data can be examined for an adapter. Paired data uses overlap analysis unless detection is enabled.\nConditions: Use the sequence already present in the input library. Explicit mate adapters also provide a fallback for paired reads lacking a usable overlap.\nExample: Pass --adapter_sequence CTGAGTCTGATC.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapter_sequence",
            "short": "-a"
          }
        },
        {
          "id": "adapter_sequence_r2",
          "label": "Read 2 adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--adapter_sequence_r2",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Specify the known adapter to trim from the second mate.\nValue: The literal auto or an uppercase A/C/G/T sequence of at least four bases.\nIf omitted: With an explicit read 1 adapter and no paired auto-detection this release inherits the read 1 adapter. Otherwise it starts in auto mode.\nConditions: Use the sequence already present in the input library. Explicit mate adapters also provide a fallback for paired reads lacking a usable overlap.\nExample: Pass --adapter_sequence_r2 CTGAGTCTGATC.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapter_sequence_r2"
          }
        },
        {
          "id": "adapter_fasta",
          "label": "Additional adapter FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 23,
            "prefix": "--adapter_fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a set of adapter sequences for trimming both mate directions.\nValue: One local FASTA of adapter records.\nIf omitted: The program uses its configured single sequences or detection.\nConditions: Duplicate sequences are deduplicated and records shorter than six bases are skipped.\nExample: Pass --adapter_fasta adapters.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapter_fasta"
          }
        },
        {
          "id": "detect_adapter_for_pe",
          "label": "Detect paired-read adapters",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--detect_adapter_for_pe"
          },
          "doc": "Purpose: Scan paired input files to infer mate adapters in addition to overlap trimming.\nValue: Enable this switch without an operand.\nIf omitted: Paired preprocessing uses overlap-based trimming and any explicitly specified sequences.\nConditions: Detection needs seekable file input. Standard input disables this evaluation pass.\nExample: Enable --detect_adapter_for_pe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--detect_adapter_for_pe",
            "short": "-2"
          }
        },
        {
          "id": "allow_gap_overlap_trimming",
          "label": "Allow a gap in overlap trimming",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--allow_gap_overlap_trimming"
          },
          "doc": "Purpose: Allow up to one gap in a paired overlap when trimming adapters.\nValue: Enable this switch without an operand.\nIf omitted: Overlap-based adapter trimming uses the ungapped path.\nConditions: Affects paired overlap trimming with adapter trimming enabled.\nExample: Enable --allow_gap_overlap_trimming.",
          "taffish:cli": {
            "origin": "local",
            "long": "--allow_gap_overlap_trimming"
          }
        },
        {
          "id": "dimer_max_len",
          "label": "Adapter dimer length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--dimer_max_len"
          },
          "doc": "Purpose: Classify an adapter-trimmed read at or below this length as an adapter dimer.\nValue: Integer length in bases.\nIf omitted: The threshold is 2 bases.\nConditions: The classification requires adapter evidence. Inspect filtering_result.adapter_dimer_reads in the JSON.\nExample: Pass --dimer_max_len 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dimer_max_len"
          }
        },
        {
          "id": "trim_front1",
          "label": "Read 1 front trim",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--trim_front1"
          },
          "doc": "Purpose: Remove a fixed number of bases from the start of read 1.\nValue: Nonnegative number of bases. If front plus tail exceeds the read length, that read does not survive trimming.\nIf omitted: The native starting value is zero.\nConditions: Applies to single-end reads and to mate 1.\nExample: Pass --trim_front1 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_front1",
            "short": "-f"
          }
        },
        {
          "id": "trim_tail1",
          "label": "Read 1 tail trim",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--trim_tail1"
          },
          "doc": "Purpose: Remove a fixed number of bases from the end of read 1.\nValue: Nonnegative number of bases. If front plus tail exceeds the read length, that read does not survive trimming.\nIf omitted: The native starting value is zero.\nConditions: Applies to single-end reads and to mate 1.\nExample: Pass --trim_tail1 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_tail1",
            "short": "-t"
          }
        },
        {
          "id": "max_len1",
          "label": "Read 1 maximum length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--max_len1"
          },
          "doc": "Purpose: Shorten longer reads at the tail of read 1.\nValue: Integer length in bases. Zero leaves the length uncapped.\nIf omitted: The native starting value is zero.\nConditions: Applies to single-end reads and to mate 1.\nExample: Pass --max_len1 40.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_len1",
            "short": "-b"
          }
        },
        {
          "id": "trim_front2",
          "label": "Read 2 front trim",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--trim_front2"
          },
          "doc": "Purpose: Remove a fixed number of bases from the start of read 2.\nValue: Nonnegative number of bases. If front plus tail exceeds the read length, that read does not survive trimming.\nIf omitted: Inherits the matching read 1 setting unless explicitly supplied.\nConditions: Applies to mate 2 of paired input.\nExample: Pass --trim_front2 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_front2",
            "short": "-F"
          }
        },
        {
          "id": "trim_tail2",
          "label": "Read 2 tail trim",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--trim_tail2"
          },
          "doc": "Purpose: Remove a fixed number of bases from the end of read 2.\nValue: Nonnegative number of bases. If front plus tail exceeds the read length, that read does not survive trimming.\nIf omitted: Inherits the matching read 1 setting unless explicitly supplied.\nConditions: Applies to mate 2 of paired input.\nExample: Pass --trim_tail2 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_tail2",
            "short": "-T"
          }
        },
        {
          "id": "max_len2",
          "label": "Read 2 maximum length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--max_len2"
          },
          "doc": "Purpose: Shorten longer reads at the tail of read 2.\nValue: Integer length in bases. Zero leaves the length uncapped.\nIf omitted: Inherits the matching read 1 setting unless explicitly supplied.\nConditions: Applies to mate 2 of paired input.\nExample: Pass --max_len2 40.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_len2",
            "short": "-B"
          }
        },
        {
          "id": "dedup",
          "label": "Remove duplicate reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--dedup"
          },
          "doc": "Purpose: Suppress duplicate single reads or duplicate pairs from the returned FASTQ.\nValue: Enable this switch without an operand.\nIf omitted: Duplication may be estimated, but duplicate records stay in the output.\nConditions: The filtering_result.passed_filter_reads count can exceed the records retained after deduplication. See summary.after_filtering and the FASTQ.\nExample: Enable --dedup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dedup",
            "short": "-D"
          }
        },
        {
          "id": "dup_calc_accuracy",
          "label": "Duplication accuracy level",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--dup_calc_accuracy"
          },
          "doc": "Purpose: Choose the memory/accuracy tier used for duplication evaluation.\nValue: Integer level 1 through 6. Out-of-range explicit values are clamped to these endpoints.\nIf omitted: The default is 1 for estimation and 3 for deduplication.\nConditions: The published help lists nominal memory tiers from 1 to 32 GB. This audit used tier 1.\nExample: Pass --dup_calc_accuracy 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dup_calc_accuracy"
          }
        },
        {
          "id": "dont_eval_duplication",
          "label": "Skip duplication estimates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--dont_eval_duplication"
          },
          "doc": "Purpose: Turn off the duplication-estimation pass.\nValue: Enable this switch without an operand.\nIf omitted: The native program estimates duplication.\nConditions: --dedup still enables the duplicate detector. Without either estimate or removal the JSON may omit the duplication section.\nExample: Enable --dont_eval_duplication.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dont_eval_duplication"
          }
        },
        {
          "id": "trim_poly_g",
          "label": "Force poly-G trimming",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--trim_poly_g"
          },
          "doc": "Purpose: Trim terminal poly-G runs even without automatic instrument detection.\nValue: Enable this switch without an operand.\nIf omitted: The tool may enable poly-G trimming after detecting certain instrument identifiers in file input.\nConditions: Mutually exclusive with --disable_trim_poly_g.\nExample: Enable --trim_poly_g.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_poly_g",
            "short": "-g"
          }
        },
        {
          "id": "poly_g_min_len",
          "label": "Minimum poly-G run",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--poly_g_min_len"
          },
          "doc": "Purpose: Set the minimum tail run length considered by poly-G trimming.\nValue: An integer count of bases.\nIf omitted: The threshold is 10 bases.\nConditions: Used when the corresponding trimming mode is active.\nExample: Pass --poly_g_min_len 8.",
          "taffish:cli": {
            "origin": "local",
            "long": "--poly_g_min_len"
          }
        },
        {
          "id": "disable_trim_poly_g",
          "label": "Disable poly-G trimming",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--disable_trim_poly_g"
          },
          "doc": "Purpose: Switch off poly-G trimming including the automatic mode.\nValue: Enable this switch without an operand.\nIf omitted: Instrument detection can enable trimming for supported file input.\nConditions: Mutually exclusive with --trim_poly_g.\nExample: Enable --disable_trim_poly_g.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable_trim_poly_g",
            "short": "-G"
          }
        },
        {
          "id": "trim_poly_x",
          "label": "Trim homopolymer tails",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--trim_poly_x"
          },
          "doc": "Purpose: Remove terminal runs of a repeated base.\nValue: Enable this switch without an operand.\nIf omitted: Poly-X trimming is disabled.\nConditions: This is independent of selecting or disabling the special poly-G rule.\nExample: Enable --trim_poly_x.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_poly_x",
            "short": "-x"
          }
        },
        {
          "id": "poly_x_min_len",
          "label": "Minimum poly-X run",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--poly_x_min_len"
          },
          "doc": "Purpose: Set the minimum tail run length considered by poly-X trimming.\nValue: An integer count of bases.\nIf omitted: The threshold is 10 bases.\nConditions: Used when the corresponding trimming mode is active.\nExample: Pass --poly_x_min_len 8.",
          "taffish:cli": {
            "origin": "local",
            "long": "--poly_x_min_len"
          }
        },
        {
          "id": "cut_front",
          "label": "Trim low-quality front",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--cut_front"
          },
          "doc": "Purpose: Scan from the front and trim until a passing window is reached.\nValue: Enable this switch without an operand.\nIf omitted: This quality-cutting pass is disabled.\nConditions: Use shared window/threshold settings or the corresponding direction-specific overrides.\nExample: Enable --cut_front.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_front",
            "short": "-5"
          }
        },
        {
          "id": "cut_tail",
          "label": "Trim low-quality tail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--cut_tail"
          },
          "doc": "Purpose: Scan from the tail and trim until a passing window is reached.\nValue: Enable this switch without an operand.\nIf omitted: This quality-cutting pass is disabled.\nConditions: Use shared window/threshold settings or the corresponding direction-specific overrides.\nExample: Enable --cut_tail.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_tail",
            "short": "-3"
          }
        },
        {
          "id": "cut_right",
          "label": "Cut at first low-quality window",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--cut_right"
          },
          "doc": "Purpose: Scan from the front and remove the first failing window and the remainder to its right.\nValue: Enable this switch without an operand.\nIf omitted: This quality-cutting pass is disabled.\nConditions: Use shared window/threshold settings or the corresponding direction-specific overrides.\nExample: Enable --cut_right.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_right",
            "short": "-r"
          }
        },
        {
          "id": "cut_window_size",
          "label": "Shared window width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "--cut_window_size"
          },
          "doc": "Purpose: Set the window width for quality-window cutting.\nValue: Integer from 1 to 1000 bases.\nIf omitted: The built-in setting is 4.\nConditions: Only changes cutting when a quality-cutting pass is selected.\nExample: Pass --cut_window_size 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_window_size",
            "short": "-W"
          }
        },
        {
          "id": "cut_mean_quality",
          "label": "Shared mean quality threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--cut_mean_quality"
          },
          "doc": "Purpose: Set the mean quality threshold for quality-window cutting.\nValue: Integer Phred score from 1 to 30 while any cutting pass is active.\nIf omitted: The built-in setting is 20.\nConditions: Explicit values are checked when any quality-cutting pass runs. The binary rejects 31 despite help text that gives an upper bound of 36.\nExample: Pass --cut_mean_quality 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_mean_quality",
            "short": "-M"
          }
        },
        {
          "id": "cut_front_window_size",
          "label": "Front window width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--cut_front_window_size"
          },
          "doc": "Purpose: Set the window width for the front cutting pass.\nValue: Integer from 1 to 1000 bases.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Only changes cutting when a quality-cutting pass is selected.\nExample: Pass --cut_front_window_size 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_front_window_size"
          }
        },
        {
          "id": "cut_front_mean_quality",
          "label": "Front mean quality threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "--cut_front_mean_quality"
          },
          "doc": "Purpose: Set the mean quality threshold for the front cutting pass.\nValue: Integer Phred score from 1 to 30 while any cutting pass is active.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Explicit values are checked when any quality-cutting pass runs. The binary rejects 31 despite help text that gives an upper bound of 36.\nExample: Pass --cut_front_mean_quality 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_front_mean_quality"
          }
        },
        {
          "id": "cut_tail_window_size",
          "label": "Tail window width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--cut_tail_window_size"
          },
          "doc": "Purpose: Set the window width for the tail cutting pass.\nValue: Integer from 1 to 1000 bases.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Only changes cutting when a quality-cutting pass is selected.\nExample: Pass --cut_tail_window_size 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_tail_window_size"
          }
        },
        {
          "id": "cut_tail_mean_quality",
          "label": "Tail mean quality threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "--cut_tail_mean_quality"
          },
          "doc": "Purpose: Set the mean quality threshold for the tail cutting pass.\nValue: Integer Phred score from 1 to 30 while any cutting pass is active.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Explicit values are checked when any quality-cutting pass runs. The binary rejects 31 despite help text that gives an upper bound of 36.\nExample: Pass --cut_tail_mean_quality 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_tail_mean_quality"
          }
        },
        {
          "id": "cut_right_window_size",
          "label": "Right window width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--cut_right_window_size"
          },
          "doc": "Purpose: Set the window width for the right cutting pass.\nValue: Integer from 1 to 1000 bases.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Only changes cutting when a quality-cutting pass is selected.\nExample: Pass --cut_right_window_size 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_right_window_size"
          }
        },
        {
          "id": "cut_right_mean_quality",
          "label": "Right mean quality threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--cut_right_mean_quality"
          },
          "doc": "Purpose: Set the mean quality threshold for the right cutting pass.\nValue: Integer Phred score from 1 to 30 while any cutting pass is active.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Explicit values are checked when any quality-cutting pass runs. The binary rejects 31 despite help text that gives an upper bound of 36.\nExample: Pass --cut_right_mean_quality 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_right_mean_quality"
          }
        },
        {
          "id": "disable_quality_filtering",
          "label": "Disable quality filtering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 52,
            "prefix": "--disable_quality_filtering"
          },
          "doc": "Purpose: Bypass the quality-based read filter.\nValue: Enable this switch without an operand.\nIf omitted: Quality filtering is enabled.\nConditions: Length and complexity filtering, optional cutting, and other steps keep their own settings.\nExample: Enable --disable_quality_filtering.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable_quality_filtering",
            "short": "-Q"
          }
        },
        {
          "id": "qualified_quality_phred",
          "label": "Qualified-base threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "--qualified_quality_phred"
          },
          "doc": "Purpose: Count bases below this score as unqualified.\nValue: Integer Phred score from 0 to 93.\nIf omitted: The threshold is Q15.\nConditions: Used by the quality filter with --unqualified_percent_limit.\nExample: Pass --qualified_quality_phred 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--qualified_quality_phred",
            "short": "-q"
          }
        },
        {
          "id": "unqualified_percent_limit",
          "label": "Allowed low-quality bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--unqualified_percent_limit"
          },
          "doc": "Purpose: Set the maximum permitted percentage of unqualified bases in each read.\nValue: Integer percentage from 0 to 100.\nIf omitted: The limit is 40 percent.\nConditions: Bases below the qualified-quality threshold count toward this limit.\nExample: Pass --unqualified_percent_limit 30.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unqualified_percent_limit",
            "short": "-u"
          }
        },
        {
          "id": "n_base_limit",
          "label": "Ambiguous-base limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "--n_base_limit"
          },
          "doc": "Purpose: Discard a read when its number of N bases exceeds the limit.\nValue: Integer from 0 to 50 bases.\nIf omitted: The limit is 5 N bases.\nConditions: Part of native quality filtering.\nExample: Pass --n_base_limit 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--n_base_limit",
            "short": "-n"
          }
        },
        {
          "id": "average_qual",
          "label": "Minimum average quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "--average_qual"
          },
          "doc": "Purpose: Discard a read if its average quality falls below this value.\nValue: Integer Phred score from 0 to 93.\nIf omitted: Zero imposes no average-quality filter.\nConditions: Used when quality filtering is active.\nExample: Pass --average_qual 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--average_qual",
            "short": "-e"
          }
        },
        {
          "id": "disable_length_filtering",
          "label": "Disable length filtering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 57,
            "prefix": "--disable_length_filtering"
          },
          "doc": "Purpose: Bypass the read-length filter.\nValue: Enable this switch without an operand.\nIf omitted: Length filtering is enabled.\nConditions: Other filtering and trimming steps remain individually selectable.\nExample: Enable --disable_length_filtering.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable_length_filtering",
            "short": "-L"
          }
        },
        {
          "id": "length_required",
          "label": "Minimum retained length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 58,
            "prefix": "--length_required"
          },
          "doc": "Purpose: Discard shorter reads after trimming.\nValue: Nonnegative integer length in bases.\nIf omitted: The minimum is 15 bases.\nConditions: This release accepts zero. With length filtering disabled, the length threshold does not remove reads.\nExample: Pass --length_required 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--length_required",
            "short": "-l"
          }
        },
        {
          "id": "length_limit",
          "label": "Maximum retained length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 59,
            "prefix": "--length_limit"
          },
          "doc": "Purpose: Discard reads longer than the configured limit.\nValue: An integer number of bases. Zero means unlimited.\nIf omitted: No upper bound is imposed.\nConditions: This filter discards long reads. The --max_len1 and --max_len2 settings trim their tails.\nExample: Pass --length_limit 75.",
          "taffish:cli": {
            "origin": "local",
            "long": "--length_limit"
          }
        },
        {
          "id": "low_complexity_filter",
          "label": "Filter low-complexity reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--low_complexity_filter"
          },
          "doc": "Purpose: Discard reads with too few changes between adjacent bases.\nValue: Enable this switch without an operand.\nIf omitted: This filter is disabled.\nConditions: The threshold is the percentage of adjacent base pairs that differ.\nExample: Enable --low_complexity_filter.",
          "taffish:cli": {
            "origin": "local",
            "long": "--low_complexity_filter",
            "short": "-y"
          }
        },
        {
          "id": "complexity_threshold",
          "label": "Minimum complexity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 61,
            "prefix": "--complexity_threshold"
          },
          "doc": "Purpose: Set the minimum fraction of adjacent base transitions required to pass.\nValue: An integer percentage from 0 to 100. The release clamps values outside this percentage range.\nIf omitted: The threshold is 30 percent.\nConditions: Used when --low_complexity_filter is enabled.\nExample: Pass --complexity_threshold 25.",
          "taffish:cli": {
            "origin": "local",
            "long": "--complexity_threshold",
            "short": "-Y"
          }
        },
        {
          "id": "filter_by_index1",
          "label": "Excluded first indexes",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 62,
            "prefix": "--filter_by_index1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the first barcode list used to exclude matching reads.\nValue: One uncompressed text file with one uppercase A/C/G/T barcode per line.\nIf omitted: No list is loaded for this index.\nConditions: The barcode is read from the sequencing read header. Set --filter_by_index_threshold to adjust the allowed difference.\nExample: Pass --filter_by_index1 index1.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--filter_by_index1"
          }
        },
        {
          "id": "filter_by_index2",
          "label": "Excluded second indexes",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 63,
            "prefix": "--filter_by_index2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the second barcode list used to exclude matching reads.\nValue: One uncompressed text file with one uppercase A/C/G/T barcode per line.\nIf omitted: No list is loaded for this index.\nConditions: The barcode is read from the sequencing read header. Set --filter_by_index_threshold to adjust the allowed difference.\nExample: Pass --filter_by_index2 index2.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--filter_by_index2"
          }
        },
        {
          "id": "filter_by_index_threshold",
          "label": "Index mismatch allowance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 64,
            "prefix": "--filter_by_index_threshold"
          },
          "doc": "Purpose: Allow this many base differences when evaluating an excluded index.\nValue: An integer mismatch count.\nIf omitted: Zero requires an exact match.\nConditions: Supply at least one index list to activate index filtering.\nExample: Pass --filter_by_index_threshold 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--filter_by_index_threshold"
          }
        },
        {
          "id": "correction",
          "label": "Correct overlapping mates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 65,
            "prefix": "--correction"
          },
          "doc": "Purpose: Allow quality-based base correction in a paired overlap.\nValue: Enable this switch without an operand.\nIf omitted: Correction is off except that merging enables it automatically.\nConditions: In single-end mode the release prints a warning and ignores the switch.\nExample: Enable --correction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--correction",
            "short": "-c"
          }
        },
        {
          "id": "overlap_len_require",
          "label": "Minimum overlap length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 66,
            "prefix": "--overlap_len_require"
          },
          "doc": "Purpose: Set the shortest acceptable mate overlap for paired overlap analysis.\nValue: An integer number of bases.\nIf omitted: The native starting value is 30.\nConditions: Affects overlap-based pairing, trimming, correction and merging.\nExample: Pass --overlap_len_require 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overlap_len_require"
          }
        },
        {
          "id": "overlap_diff_limit",
          "label": "Allowed overlap mismatches",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 67,
            "prefix": "--overlap_diff_limit"
          },
          "doc": "Purpose: Set the maximum absolute mismatch count for paired overlap analysis.\nValue: An integer count of mismatching bases.\nIf omitted: The native starting value is 5.\nConditions: Affects overlap-based pairing, trimming, correction and merging.\nExample: Pass --overlap_diff_limit 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overlap_diff_limit"
          }
        },
        {
          "id": "overlap_diff_percent_limit",
          "label": "Allowed mismatch percentage",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 68,
            "prefix": "--overlap_diff_percent_limit"
          },
          "doc": "Purpose: Set the maximum percentage of mismatches for paired overlap analysis.\nValue: An integer percentage from 0 to 100.\nIf omitted: The native starting value is 20.\nConditions: Affects overlap-based pairing, trimming, correction and merging.\nExample: Pass --overlap_diff_percent_limit 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overlap_diff_percent_limit"
          }
        },
        {
          "id": "umi",
          "label": "Enable UMI extraction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 69,
            "prefix": "--umi"
          },
          "doc": "Purpose: Move the selected molecular identifier into the read name.\nValue: Enable this switch without an operand.\nIf omitted: Read names receive no UMI annotation.\nConditions: Set --umi_loc. A read-derived identifier also needs a positive --umi_len.\nExample: Enable --umi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi",
            "short": "-U"
          }
        },
        {
          "id": "umi_loc",
          "label": "UMI location",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "index1",
                "index2",
                "read1",
                "read2",
                "per_index",
                "per_read"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--umi_loc"
          },
          "doc": "Purpose: Select the indexed header field or the read end from which to extract the identifier.\nValue: index1/index2 select header indexes, read1/read2 select leading bases, and per_index/per_read combine the available index or read identifiers.\nIf omitted: UMI processing without a location fails.\nConditions: This form emits the lowercase native names. index2 and read2 require paired input.\nExample: Pass --umi_loc read1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi_loc"
          }
        },
        {
          "id": "umi_len",
          "label": "Read-derived UMI length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 71,
            "prefix": "--umi_len"
          },
          "doc": "Purpose: Extract leading read bases as the UMI.\nValue: Integer from 1 to 100 bases for a read-derived UMI.\nIf omitted: The native value is zero, which cannot supply a read-derived UMI.\nConditions: Use for read1, read2 or per_read. A positive length is invalid for a header-index location.\nExample: Pass --umi_len 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi_len"
          }
        },
        {
          "id": "umi_prefix",
          "label": "UMI prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 72,
            "prefix": "--umi_prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Prefix the UMI written in the read name.\nValue: Fewer than ten alphanumeric characters.\nIf omitted: The UMI has no prefix.\nConditions: When a prefix is set, fastp joins it to the identifier with an underscore.\nExample: Pass --umi_prefix U.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi_prefix"
          }
        },
        {
          "id": "umi_skip",
          "label": "Bases to skip after UMI",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 73,
            "prefix": "--umi_skip"
          },
          "doc": "Purpose: Discard additional bases immediately following a read-derived UMI.\nValue: Integer from 0 to 100 bases.\nIf omitted: No additional bases are discarded.\nConditions: A positive skip is accepted only for a read-derived location.\nExample: Pass --umi_skip 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi_skip"
          }
        },
        {
          "id": "umi_delim",
          "label": "UMI name delimiter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 74,
            "prefix": "--umi_delim",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the text separating the original read name from the UMI tag.\nValue: A delimiter string.\nIf omitted: The delimiter is a colon.\nConditions: The delimiter between the name and tag is separate from the underscore linking a UMI prefix.\nExample: Pass --umi_delim _.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi_delim"
          }
        },
        {
          "id": "overrepresentation_analysis",
          "label": "Profile overrepresented sequences",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 75,
            "prefix": "--overrepresentation_analysis"
          },
          "doc": "Purpose: Collect frequent sequence fragments for the QC report.\nValue: Enable this switch without an operand.\nIf omitted: This report section is disabled.\nConditions: The evaluation pass that selects candidate fragments requires seekable files. Inspect the per-read JSON sections.\nExample: Enable --overrepresentation_analysis.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overrepresentation_analysis",
            "short": "-p"
          }
        },
        {
          "id": "overrepresentation_sampling",
          "label": "Sampling interval",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 76,
            "prefix": "--overrepresentation_sampling"
          },
          "doc": "Purpose: Examine one read per interval when profiling overrepresented sequences.\nValue: Integer from 1 to 10000 reads.\nIf omitted: The sampling interval is 20.\nConditions: Smaller intervals sample a larger fraction. Selection of fragments requires the evaluation pass.\nExample: Pass --overrepresentation_sampling 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overrepresentation_sampling",
            "short": "-P"
          }
        },
        {
          "id": "json",
          "label": "JSON report path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 77,
            "prefix": "--json",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the JSON QC report at this path.\nValue: One writable report filename.\nIf omitted: The report is written to fastp.json in the working directory.\nConditions: Consult summary.before_filtering and summary.after_filtering for read and base counts, and filtering_result for filter decisions.\nExample: Pass --json run.json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--json",
            "short": "-j"
          }
        },
        {
          "id": "html",
          "label": "HTML report path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 78,
            "prefix": "--html",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the HTML QC report at this path.\nValue: One writable report filename.\nIf omitted: The report is written to fastp.html in the working directory.\nConditions: This is a human-readable report. The native short spelling -h takes a filename.\nExample: Pass --html run.html.",
          "taffish:cli": {
            "origin": "local",
            "long": "--html",
            "short": "-h"
          }
        },
        {
          "id": "report_title",
          "label": "HTML report title",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 79,
            "prefix": "--report_title",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the title displayed in the HTML QC report.\nValue: One text argument, including spaces if needed.\nIf omitted: The title is fastp report.\nConditions: This changes visible report text and does not change filtering.\nExample: Pass --report_title Unit sample QC.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report_title",
            "short": "-R"
          }
        },
        {
          "id": "thread",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--thread"
          },
          "doc": "Purpose: Request processing workers for this fastp invocation.\nValue: An integer. A value below one selects one worker.\nIf omitted: The native starting count is 3.\nConditions: The packaged guide suggests starting with one to four workers. If the request exceeds both four and the CPU count visible to fastp, it is reduced to that count with a message on stderr. Fixed-count output splitting can reduce the count further.\nExample: Pass --thread 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--thread",
            "short": "-w"
          }
        },
        {
          "id": "split",
          "label": "Split by file count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 81,
            "prefix": "--split"
          },
          "doc": "Purpose: Distribute passing reads across numbered output files.\nValue: Integer file count from 2 to 999.\nIf omitted: No count-based split is requested.\nConditions: Requires seekable input. Incompatible with splitting by lines, stdout, and merging. Pack boundaries can make part sizes unequal.\nExample: Pass --split 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--split",
            "short": "-s"
          }
        },
        {
          "id": "split_by_lines",
          "label": "Split by FASTQ line count",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 82,
            "prefix": "--split_by_lines"
          },
          "doc": "Purpose: Roll over numbered FASTQ outputs using a target number of lines.\nValue: Integer at least 1000 and divisible by four. A FASTQ record has four lines.\nIf omitted: No line-based split is requested.\nConditions: Files roll over at processing boundaries. A part can exceed the target. Incompatible with fixed split count, stdout and merging.\nExample: Pass --split_by_lines 1000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--split_by_lines",
            "short": "-S"
          }
        },
        {
          "id": "split_prefix_digits",
          "label": "Numbered part prefix width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 83,
            "prefix": "--split_prefix_digits"
          },
          "doc": "Purpose: Pad sequential part numbers with leading zeros.\nValue: Integer from 0 to 10 digits. Zero disables padding.\nIf omitted: The prefix is padded to four digits.\nConditions: Used in either splitting mode. The basename follows the number and a period.\nExample: Pass --split_prefix_digits 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--split_prefix_digits",
            "short": "-d"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With --stdout, passing FASTQ is uncompressed. Ordinary paired reads alternate. Merged records stream when --merged_out is omitted. A named merged file receives them if both destinations are set.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the filter tallies, warnings and progress on stderr. A native configuration or input-file error produces a nonzero exit.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "read_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "FASTQ files in the job directory",
          "doc": "Clean, merged, orphan, failed, overlap or numbered files with conventional FASTQ suffixes. Inspect filenames and options to determine their role.",
          "outputBinding": {
            "glob": [
              "*.fq",
              "*/*.fq",
              "*.fastq",
              "*/*.fastq",
              "*.fq.gz",
              "*/*.fq.gz",
              "*.fastq.gz",
              "*/*.fastq.gz"
            ]
          }
        },
        {
          "id": "reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "QC reports in the job directory",
          "doc": "QC reports at the job root or one directory below it. Read the full per-sample JSON to verify counts.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.html",
              "*/*.html",
              "*.htm",
              "*/*.htm"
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
          "doc": "With --stdout, passing FASTQ is uncompressed. Ordinary paired reads alternate. Merged records stream when --merged_out is omitted. A named merged file receives them if both destinations are set."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the filter tallies, warnings and progress on stderr. A native configuration or input-file error produces a nonzero exit."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Deprecated spellings --cut_by_quality5, --cut_by_quality3 and --cut_by_quality_aggressive are documented in the native help. On this release --cut_by_quality3 applies the front cut even though its warning names the tail. Use --cut_tail for the trailing end. The legacy --discard_unmerged switch has no effect."
        ],
        "missingOutputs": [
          "Names outside these suffixes, deeper or external directories and reports written beside staged inputs require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Ordinary one- and four-worker processing on the pinned image. Checked each retained read and QC total for file and stream inputs. Higher actual worker counts were not exercised."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Single-end and separate mate files in plain FASTQ, ordinary gzip and BGZF on the pinned ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/bgzf-01/result.json"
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
            "key": "sources",
            "label": "Input and output",
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "out1"
              },
              {
                "input": "in2"
              },
              {
                "input": "out2"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "stdout"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "thread"
              }
            ]
          },
          {
            "key": "adapters",
            "label": "Adapter and fixed-end trimming",
            "inputs": [
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "detect_adapter_for_pe"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              }
            ]
          },
          {
            "key": "quality",
            "label": "Quality and length filters",
            "inputs": [
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              }
            ]
          },
          {
            "key": "windows",
            "label": "Sliding windows and homopolymers",
            "inputs": [
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              }
            ]
          },
          {
            "key": "pairs",
            "label": "Paired overlap and merging",
            "inputs": [
              {
                "input": "merge"
              },
              {
                "input": "merged_out"
              },
              {
                "input": "include_unmerged"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              }
            ]
          },
          {
            "key": "tags",
            "label": "UMIs and duplication",
            "inputs": [
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              }
            ]
          },
          {
            "key": "reports",
            "label": "Reports and splitting",
            "inputs": [
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "split"
              },
              {
                "input": "split_by_lines"
              },
              {
                "input": "split_prefix_digits"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "compression-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "compression"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "compression"
                  },
                  "value": 9
                }
              ]
            },
            "doc": "compression must fall between 1 and 9, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "compression"
              }
            }
          },
          {
            "key": "reads-to-process-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "reads_to_process"
              },
              "value": 0
            },
            "doc": "reads_to_process must be at least 0.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "reads_to_process"
              }
            }
          },
          {
            "key": "trim-front1-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "trim_front1"
              },
              "value": 0
            },
            "doc": "trim_front1 cannot be negative; the read length determines how much sequence remains.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim_front1"
              }
            }
          },
          {
            "key": "trim-front2-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "trim_front2"
              },
              "value": 0
            },
            "doc": "trim_front2 cannot be negative; the read length determines how much sequence remains.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim_front2"
              }
            }
          },
          {
            "key": "trim-tail1-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "trim_tail1"
              },
              "value": 0
            },
            "doc": "trim_tail1 cannot be negative; the read length determines how much sequence remains.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim_tail1"
              }
            }
          },
          {
            "key": "trim-tail2-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "trim_tail2"
              },
              "value": 0
            },
            "doc": "trim_tail2 cannot be negative; the read length determines how much sequence remains.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim_tail2"
              }
            }
          },
          {
            "key": "qualified-quality-phred-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "qualified_quality_phred"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "qualified_quality_phred"
                  },
                  "value": 93
                }
              ]
            },
            "doc": "qualified_quality_phred must fall between 0 and 93, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "qualified_quality_phred"
              }
            }
          },
          {
            "key": "average-qual-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "average_qual"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "average_qual"
                  },
                  "value": 93
                }
              ]
            },
            "doc": "average_qual must fall between 0 and 93, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "average_qual"
              }
            }
          },
          {
            "key": "unqualified-percent-limit-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "unqualified_percent_limit"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "unqualified_percent_limit"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "unqualified_percent_limit must fall between 0 and 100, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "unqualified_percent_limit"
              }
            }
          },
          {
            "key": "n-base-limit-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "n_base_limit"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "n_base_limit"
                  },
                  "value": 50
                }
              ]
            },
            "doc": "n_base_limit must fall between 0 and 50, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "n_base_limit"
              }
            }
          },
          {
            "key": "length-required-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "length_required"
              },
              "value": 0
            },
            "doc": "length_required must be at least 0.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "length_required"
              }
            }
          },
          {
            "key": "overlap-diff-percent-limit-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "overlap_diff_percent_limit"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "overlap_diff_percent_limit"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "overlap_diff_percent_limit must fall between 0 and 100, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "overlap_diff_percent_limit"
              }
            }
          },
          {
            "key": "overrepresentation-sampling-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "overrepresentation_sampling"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "overrepresentation_sampling"
                  },
                  "value": 10000
                }
              ]
            },
            "doc": "overrepresentation_sampling must fall between 1 and 10000, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "overrepresentation_sampling"
              }
            }
          },
          {
            "key": "cut-mean-quality-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_mean_quality"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_mean_quality"
                  },
                  "value": 30
                }
              ]
            },
            "doc": "cut_mean_quality must fall between 1 and 30, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_mean_quality"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-window-size-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_window_size"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_window_size"
                  },
                  "value": 1000
                }
              ]
            },
            "doc": "cut_window_size must fall between 1 and 1000, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_window_size"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-front-mean-quality-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_front_mean_quality"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_front_mean_quality"
                  },
                  "value": 30
                }
              ]
            },
            "doc": "cut_front_mean_quality must fall between 1 and 30, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_front_mean_quality"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-front-window-size-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_front_window_size"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_front_window_size"
                  },
                  "value": 1000
                }
              ]
            },
            "doc": "cut_front_window_size must fall between 1 and 1000, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_front_window_size"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-tail-mean-quality-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_tail_mean_quality"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_tail_mean_quality"
                  },
                  "value": 30
                }
              ]
            },
            "doc": "cut_tail_mean_quality must fall between 1 and 30, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_tail_mean_quality"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-tail-window-size-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_tail_window_size"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_tail_window_size"
                  },
                  "value": 1000
                }
              ]
            },
            "doc": "cut_tail_window_size must fall between 1 and 1000, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_tail_window_size"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-right-mean-quality-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_right_mean_quality"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_right_mean_quality"
                  },
                  "value": 30
                }
              ]
            },
            "doc": "cut_right_mean_quality must fall between 1 and 30, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_right_mean_quality"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-right-window-size-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_right_window_size"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_right_window_size"
                  },
                  "value": 1000
                }
              ]
            },
            "doc": "cut_right_window_size must fall between 1 and 1000, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_right_window_size"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "split-prefix-digits-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "split_prefix_digits"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "split_prefix_digits"
                  },
                  "value": 10
                }
              ]
            },
            "doc": "split_prefix_digits must fall between 0 and 10, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "split_prefix_digits"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "split"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "split_by_lines"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "split-by-lines-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "split_by_lines"
              },
              "value": 1000
            },
            "doc": "split_by_lines must be at least 1000.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "split_by_lines"
              }
            }
          },
          {
            "key": "split-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "split"
                  },
                  "value": 2
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "split"
                  },
                  "value": 999
                }
              ]
            },
            "doc": "split must fall between 2 and 999, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "split"
              }
            }
          },
          {
            "key": "one-split-strategy",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "split_by_lines"
                }
              }
            },
            "doc": "Select one splitting strategy.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "split"
              }
            }
          },
          {
            "key": "one-pair-input-layout",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "interleaved_in"
                }
              }
            },
            "doc": "A separate second mate and interleaved input cannot be combined.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "in2"
              }
            }
          },
          {
            "key": "no-split-on-stdout",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "stdout"
                }
              }
            },
            "doc": "Numbered part files require file output.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "split"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "split_by_lines"
                  }
                }
              ]
            }
          },
          {
            "key": "no-merge-when-splitting",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "merge"
                }
              }
            },
            "doc": "Splitting and merging cannot be combined.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "split"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "split_by_lines"
                  }
                }
              ]
            }
          },
          {
            "key": "poly-g-mode",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "disable_trim_poly_g"
                }
              }
            },
            "doc": "Choose one policy for poly-G trimming.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "trim_poly_g"
              }
            }
          },
          {
            "key": "merge-needs-pairs",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "in2"
                  }
                },
                {
                  "op": "emitted",
                  "ref": {
                    "input": "interleaved_in"
                  }
                }
              ]
            },
            "doc": "Merging requires paired input.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "merge"
              }
            }
          },
          {
            "key": "merge-destination",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "merged_out"
                  }
                },
                {
                  "op": "emitted",
                  "ref": {
                    "input": "stdout"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out1"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out2"
                        }
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Supply a merged destination or stdout. A lone read 1 output can serve as the merged destination.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "merge"
              }
            }
          },
          {
            "key": "out1-ordinary-mate-output",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out2"
              }
            },
            "doc": "Ordinary paired FASTQ file output requires both mate filenames.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in2"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "interleaved_in"
                      }
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "stdout"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "merge"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "out1"
                  }
                }
              ]
            }
          },
          {
            "key": "out2-ordinary-mate-output",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out1"
              }
            },
            "doc": "Ordinary paired FASTQ file output requires both mate filenames.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in2"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "interleaved_in"
                      }
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "stdout"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "merge"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "out2"
                  }
                }
              ]
            }
          },
          {
            "key": "read2-output-needs-pairs",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "in2"
                  }
                },
                {
                  "op": "emitted",
                  "ref": {
                    "input": "interleaved_in"
                  }
                }
              ]
            },
            "doc": "A read 2 file requires paired input.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out2"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "stdout"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "distinct-mate-files",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "out1"
                },
                {
                  "input": "out2"
                }
              ]
            },
            "doc": "The two ordinary mate outputs must have different path strings.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out1"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "out2"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "stdout"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "merge"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "umi-location",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "umi_loc"
              }
            },
            "doc": "UMI extraction requires a location.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "umi"
              }
            }
          },
          {
            "key": "read-umi-length-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "umi_len"
              }
            },
            "doc": "A read-derived UMI requires an extraction length.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "emitted",
                  "ref": {
                    "input": "umi"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_loc"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_loc"
                      },
                      "value": "read1"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_loc"
                      },
                      "value": "read2"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_loc"
                      },
                      "value": "per_read"
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "umi-len-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "umi_len"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "umi_len"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "umi_len must fall between 1 and 100, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_len"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "umi"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "umi_loc"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "read1"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "read2"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "per_read"
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "umi-skip-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "umi_skip"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "umi_skip"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "umi_skip must fall between 0 and 100, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_skip"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "umi"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "umi_loc"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "read1"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "read2"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "per_read"
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "index-umi-umi-len",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "umi_len"
              },
              "value": 0
            },
            "doc": "A header-index UMI cannot consume a positive number of read bases.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "umi"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "umi_loc"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "index1"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "index2"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "per_index"
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_len"
                  }
                }
              ]
            }
          },
          {
            "key": "index-umi-umi-skip",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "umi_skip"
              },
              "value": 0
            },
            "doc": "A header-index UMI cannot consume a positive number of read bases.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "umi"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "umi_loc"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "index1"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "index2"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "per_index"
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_skip"
                  }
                }
              ]
            }
          },
          {
            "key": "umi-mate2",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "in2"
                  }
                },
                {
                  "op": "emitted",
                  "ref": {
                    "input": "interleaved_in"
                  }
                }
              ]
            },
            "doc": "A read 2 or index 2 UMI needs paired input.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "emitted",
                  "ref": {
                    "input": "umi"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_loc"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_loc"
                      },
                      "value": "index2"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_loc"
                      },
                      "value": "read2"
                    }
                  ]
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "single-report",
            "label": "Review single-end quality",
            "doc": "Inspect before/after read and base totals in JSON and inspect the HTML QC plots. This task supplies no clean-read destination.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "in1"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect before/after read and base totals in JSON and inspect the HTML QC plots. This task supplies no clean-read destination.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Choose JSON and HTML paths and give the HTML report a title.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "json"
                    },
                    "value": "qc.json"
                  },
                  {
                    "ref": {
                      "input": "html"
                    },
                    "value": "qc.html"
                  },
                  {
                    "ref": {
                      "input": "report_title"
                    },
                    "value": "Unit sample QC"
                  }
                ]
              },
              {
                "key": "limit",
                "doc": "Read only the first two input units with one worker.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "reads_to_process"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "protected",
                "doc": "Use fresh report names and protect them against replacement.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "json"
                    },
                    "value": "new.json"
                  },
                  {
                    "ref": {
                      "input": "html"
                    },
                    "value": "new.html"
                  },
                  {
                    "ref": {
                      "input": "dont_overwrite"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "overrepresented",
                "doc": "Sample every second input read during the overrepresentation evaluation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "overrepresentation_analysis"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overrepresentation_sampling"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single-report",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "in2"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "interleaved_in"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "stdout"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "merge"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split_by_lines"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "out1"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "single-clean",
            "label": "Write filtered single-end reads",
            "doc": "Read one single-end FASTQ, save passing records in the chosen file, and inspect the two QC reports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "out1"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "stdout"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "out1"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read one single-end FASTQ, save passing records in the chosen file, and inspect the two QC reports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  }
                ]
              },
              {
                "key": "four-workers",
                "doc": "Process 2,048 artificial lane records with four workers. Retrieve the whole cleaned FASTQ and confirm 2,048 retained reads in the JSON report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "lane-1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_adapter_trimming"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_trim_poly_g"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  }
                ]
              },
              {
                "key": "failed",
                "doc": "Write the discarded records and their annotated reasons separately.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "failed_out"
                    },
                    "value": "failed.fq"
                  },
                  {
                    "ref": {
                      "input": "compression"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "fixed-trim",
                "doc": "Trim the ends of each read, then cap its output length.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "trim_front1"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "trim_tail1"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "max_len1"
                    },
                    "value": 40
                  }
                ]
              },
              {
                "key": "thresholds",
                "doc": "Set the low-quality fraction, N limit and mean-quality filter for each read.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "qualified_quality_phred"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "unqualified_percent_limit"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "n_base_limit"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "average_qual"
                    },
                    "value": 15
                  }
                ]
              },
              {
                "key": "length-complexity",
                "doc": "Apply minimum and maximum lengths and the adjacent-base complexity filter.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "length_required"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "length_limit"
                    },
                    "value": 75
                  },
                  {
                    "ref": {
                      "input": "low_complexity_filter"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "complexity_threshold"
                    },
                    "value": 25
                  }
                ]
              },
              {
                "key": "phred64",
                "doc": "Convert the supplied legacy Phred+64 FASTQ to Phred+33 and keep its reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "phred64.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "phred64"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_quality_filtering"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_length_filtering"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "known-adapter",
                "doc": "Trim the specified adapter sequence and count short adapter-supported dimers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "adapters.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "adapter_sequence"
                    },
                    "value": "CTGAGTCTGATC"
                  },
                  {
                    "ref": {
                      "input": "dimer_max_len"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "adapter-list",
                "doc": "Read the additional adapter sequences from the supplied FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "adapters.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "adapter_fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "adapters.fa"
                    }
                  }
                ]
              },
              {
                "key": "poly-g",
                "doc": "Use a minimum poly-G run length of eight and leave adapter trimming off.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "tails.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "trim_poly_g"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "poly_g_min_len"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "disable_adapter_trimming"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "poly-x",
                "doc": "Enable poly-X trimming and switch off the special poly-G pass.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "tails.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "trim_poly_x"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "poly_x_min_len"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "disable_trim_poly_g"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cut-ends",
                "doc": "Trim the low-quality front and tail using shared and end-specific settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "window.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "cut_front"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cut_tail"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cut_window_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "cut_mean_quality"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "cut_front_window_size"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "cut_front_mean_quality"
                    },
                    "value": 18
                  },
                  {
                    "ref": {
                      "input": "cut_tail_window_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "cut_tail_mean_quality"
                    },
                    "value": 19
                  }
                ]
              },
              {
                "key": "cut-right",
                "doc": "Cut at the first low-quality window encountered from the left.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "window.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "cut_right"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cut_right_window_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "cut_right_mean_quality"
                    },
                    "value": 20
                  }
                ]
              },
              {
                "key": "mgi",
                "doc": "Normalize MGI-format identifiers in the supplied FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "mgi.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "fix_mgi_id"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "index",
                "doc": "Exclude records with the listed index 1 barcode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "filter_by_index1"
                    },
                    "value": {
                      "class": "File",
                      "location": "index1.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "filter_by_index_threshold"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single-clean",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "in2"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "interleaved_in"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "stdout"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "merge"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split_by_lines"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out1"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "single-stdout",
            "label": "Stream filtered single-end reads",
            "doc": "Capture passing records as uncompressed FASTQ on stdout. Reports still go to files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "stdout"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "stdout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Capture passing records as uncompressed FASTQ on stdout. Reports still go to files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "one-worker-floor",
                "doc": "Set the worker request to zero. fastp uses its one-worker minimum. Capture the two passing reads and inspect the QC report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cpu-limited",
                "doc": "Request nine workers. fastp reports a reduction on stderr if it sees fewer than nine CPUs. Check the same two passing reads in the captured FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 9
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "plain-file",
                "doc": "Read the supplied plain FASTQ file. Capture its 256 intact records on stdout and check their total in the JSON report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "plain_R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_trim_poly_g"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_adapter_trimming"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "gzip-file",
                "doc": "Read the supplied ordinary gzip file. Capture its 256 intact records on stdout and check their total in the JSON report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "gzip_R1.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_trim_poly_g"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_adapter_trimming"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "bgzf-file",
                "doc": "Read the supplied BGZF file. Capture its 256 intact records on stdout and check their total in the JSON report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "blocked_R1.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_trim_poly_g"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_adapter_trimming"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "in2"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "interleaved_in"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "stdout"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "merge"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/workers-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/bgzf-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/bgzf-source-01/result.json"
            ]
          },
          {
            "key": "paired-files",
            "label": "Write passing mates to separate FASTQs",
            "doc": "Use paired input in its original record order. Retrieve both FASTQs and consult the JSON for individual-end counts.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "in2"
              },
              {
                "input": "out1"
              },
              {
                "input": "out2"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "stdout"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "detect_adapter_for_pe"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "in2"
              },
              {
                "input": "out1"
              },
              {
                "input": "out2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use paired input in its original record order. Retrieve both FASTQs and consult the JSON for individual-end counts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  }
                ]
              },
              {
                "key": "four-workers",
                "doc": "Process 2,048 matched pairs with four workers. Each mate FASTQ contains 2,048 records. The JSON totals count 4,096 read ends.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "lane-1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "lane-2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_adapter_trimming"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_trim_poly_g"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  }
                ]
              },
              {
                "key": "orphans",
                "doc": "Separate surviving mates, exact overlaps and failed reads into their respective files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  },
                  {
                    "ref": {
                      "input": "unpaired1"
                    },
                    "value": "solo1.fq"
                  },
                  {
                    "ref": {
                      "input": "unpaired2"
                    },
                    "value": "solo2.fq"
                  },
                  {
                    "ref": {
                      "input": "failed_out"
                    },
                    "value": "failed.fq"
                  },
                  {
                    "ref": {
                      "input": "overlapped_out"
                    },
                    "value": "overlaps.fq"
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  }
                ]
              },
              {
                "key": "mate-trim",
                "doc": "Set different fixed-end trimming and length caps for mate 2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  },
                  {
                    "ref": {
                      "input": "trim_tail1"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "trim_front2"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "trim_tail2"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "max_len2"
                    },
                    "value": 38
                  }
                ]
              },
              {
                "key": "overlap",
                "doc": "Use explicit overlap criteria and base correction for paired reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  },
                  {
                    "ref": {
                      "input": "correction"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "overlap_diff_limit"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "overlap_diff_percent_limit"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "allow_gap_overlap_trimming"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "explicit-adapters",
                "doc": "Supply a known adapter for each mate.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  },
                  {
                    "ref": {
                      "input": "adapter_sequence"
                    },
                    "value": "CTGAGTCTGATC"
                  },
                  {
                    "ref": {
                      "input": "adapter_sequence_r2"
                    },
                    "value": "GATCAGACTCAG"
                  }
                ]
              },
              {
                "key": "index2",
                "doc": "Exclude matching second-index barcodes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  },
                  {
                    "ref": {
                      "input": "filter_by_index2"
                    },
                    "value": {
                      "class": "File",
                      "location": "index2.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "filter_by_index_threshold"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "infer-adapters",
                "doc": "Enable adapter evaluation on both seekable mate files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  },
                  {
                    "ref": {
                      "input": "detect_adapter_for_pe"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "bgzf-mates",
                "doc": "Read two BGZF files in matching pair order. Collect 256 records in each of the two mate FASTQs and check 512 input ends in the JSON report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "blocked_R1.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "blocked_R2.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_trim_poly_g"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_adapter_trimming"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired-files",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "in2"
                              }
                            },
                            {
                              "op": "emitted",
                              "ref": {
                                "input": "interleaved_in"
                              }
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "stdout"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "merge"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split_by_lines"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out1"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out2"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/bgzf-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/bgzf-source-01/result.json"
            ]
          },
          {
            "key": "paired-report",
            "label": "Review paired reads without clean FASTQs",
            "doc": "Generate paired QC reports without a FASTQ destination. The before/after ordinary read totals count both ends.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "in2"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "detect_adapter_for_pe"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "in2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Generate paired QC reports without a FASTQ destination. The before/after ordinary read totals count both ends.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired-report",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "in2"
                              }
                            },
                            {
                              "op": "emitted",
                              "ref": {
                                "input": "interleaved_in"
                              }
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "stdout"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "merge"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split_by_lines"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "out1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "out2"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "paired-stdout",
            "label": "Stream both mates in alternating order",
            "doc": "Return passing pairs in a single uncompressed FASTQ stream. Capture stdout separately from diagnostic stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "in2"
              },
              {
                "input": "stdout"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "detect_adapter_for_pe"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "in2"
              },
              {
                "input": "stdout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Return passing pairs in a single uncompressed FASTQ stream. Capture stdout separately from diagnostic stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "in2"
                              }
                            },
                            {
                              "op": "emitted",
                              "ref": {
                                "input": "interleaved_in"
                              }
                            }
                          ]
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "stdout"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "merge"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "interleaved-file",
            "label": "Read an interleaved FASTQ",
            "doc": "Read alternating first and second mates from one file and write two ordered mate files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "out1"
              },
              {
                "input": "out2"
              },
              {
                "input": "in2"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "stdout"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "detect_adapter_for_pe"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "out1"
              },
              {
                "input": "out2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read alternating first and second mates from one file and write two ordered mate files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  }
                ]
              },
              {
                "key": "four-workers",
                "doc": "Read 2,048 alternating pairs from a single file with four workers. Compare the read names and order between the two returned FASTQs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "lane-interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_adapter_trimming"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_trim_poly_g"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-interleaved-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "interleaved_in"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "in2"
                            }
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "stdout"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "merge"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split_by_lines"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out1"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out2"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "merge",
            "label": "Merge overlapping mates",
            "doc": "Join overlapping mates, then inspect the merged FASTQ and the merged_and_filtered JSON section. Each merged record represents a pair.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "in2"
              },
              {
                "input": "merge"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "merged_out"
              },
              {
                "input": "out1"
              },
              {
                "input": "out2"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "include_unmerged"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "stdout"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "detect_adapter_for_pe"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "in2"
              },
              {
                "input": "merge"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "merged_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Join overlapping mates, then inspect the merged FASTQ and the merged_and_filtered JSON section. Each merged record represents a pair.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "merged_out"
                    },
                    "value": "merged.fq"
                  }
                ]
              },
              {
                "key": "include",
                "doc": "Send unmerged reads to the same destination as successful merges.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "merged_out"
                    },
                    "value": "all.fq"
                  },
                  {
                    "ref": {
                      "input": "include_unmerged"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "separate",
                "doc": "Use separate mate outputs for unmerged pairs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "merged_out"
                    },
                    "value": "merged.fq"
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  }
                ]
              },
              {
                "key": "both-destinations",
                "doc": "Observe the named output when both a merged file and stdout are selected. The merged FASTQ is in the file and the stdout stream is empty.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "merged_out"
                    },
                    "value": "merged.fq"
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-merge",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "in2"
                              }
                            },
                            {
                              "op": "emitted",
                              "ref": {
                                "input": "interleaved_in"
                              }
                            }
                          ]
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "merge"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "merged_out"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "merge-stdout",
            "label": "Stream merged reads",
            "doc": "Write merged FASTQ records to stdout. This release flushes the merged output buffer. With the example input, the stream contains three 70-base records and the JSON reports six passing input ends. Count complete four-line FASTQ records in the stream.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "in2"
              },
              {
                "input": "merge"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "stdout"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "merged_out"
              },
              {
                "input": "include_unmerged"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "detect_adapter_for_pe"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "in2"
              },
              {
                "input": "merge"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "stdout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write merged FASTQ records to stdout. This release flushes the merged output buffer. With the example input, the stream contains three 70-base records and the JSON reports six passing input ends. Count complete four-line FASTQ records in the stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-merge-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "in2"
                              }
                            },
                            {
                              "op": "emitted",
                              "ref": {
                                "input": "interleaved_in"
                              }
                            }
                          ]
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "merge"
                          }
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "stdout"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "merged_out"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "split-count",
            "label": "Split output across a fixed number of files",
            "doc": "Use a seekable FASTQ. Retrieve the numbered parts and a single pair of QC reports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "out1"
              },
              {
                "input": "split"
              },
              {
                "input": "split_prefix_digits"
              },
              {
                "input": "thread"
              },
              {
                "input": "in2"
              },
              {
                "input": "out2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "detect_adapter_for_pe"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "out1"
              },
              {
                "input": "split"
              },
              {
                "input": "split_prefix_digits"
              },
              {
                "input": "thread"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a seekable FASTQ. Retrieve the numbered parts and a single pair of QC reports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "many.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "parts.fq"
                  },
                  {
                    "ref": {
                      "input": "split"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "split_prefix_digits"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-split-count",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "split"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out1"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "merge"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "stdout"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads",
              "parts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "split-lines",
            "label": "Split FASTQ by a target line count",
            "doc": "Provide a multiple of four, at least 1000 lines. Rollover occurs at processing boundaries, so part lengths can exceed the target.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "out1"
              },
              {
                "input": "split_by_lines"
              },
              {
                "input": "split_prefix_digits"
              },
              {
                "input": "thread"
              },
              {
                "input": "in2"
              },
              {
                "input": "out2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "detect_adapter_for_pe"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "out1"
              },
              {
                "input": "split_by_lines"
              },
              {
                "input": "split_prefix_digits"
              },
              {
                "input": "thread"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a multiple of four, at least 1000 lines. Rollover occurs at processing boundaries, so part lengths can exceed the target.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "many.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "parts.fq"
                  },
                  {
                    "ref": {
                      "input": "split_by_lines"
                    },
                    "value": 1000
                  },
                  {
                    "ref": {
                      "input": "split_prefix_digits"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-split-lines",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "split_by_lines"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out1"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "merge"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "stdout"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads",
              "parts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "umi",
            "label": "Move a molecular identifier into the read name",
            "doc": "Choose the location in the existing read or header. Inspect both read names and lengths in the resulting FASTQ.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "stdout"
              },
              {
                "input": "out1"
              },
              {
                "input": "in2"
              },
              {
                "input": "out2"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "merge"
              },
              {
                "input": "merged_out"
              },
              {
                "input": "include_unmerged"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "detect_adapter_for_pe"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "stdout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the location in the existing read or header. Inspect both read names and lengths in the resulting FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "umi"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "umi_loc"
                    },
                    "value": "read1"
                  },
                  {
                    "ref": {
                      "input": "umi_len"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "read-prefix",
                "doc": "Use the first three bases as the identifier, skip one more base and attach the U prefix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "umi"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "umi_loc"
                    },
                    "value": "read1"
                  },
                  {
                    "ref": {
                      "input": "umi_len"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "umi_skip"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "umi_prefix"
                    },
                    "value": "U"
                  },
                  {
                    "ref": {
                      "input": "umi_delim"
                    },
                    "value": "_"
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "paired-index",
                "doc": "Use the two index values in each paired FASTQ header.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "in2"
                    },
                    "value": {
                      "class": "File",
                      "location": "R2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "umi"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "umi_loc"
                    },
                    "value": "per_index"
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-umi",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "umi"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "umi_loc"
                          }
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "stdout"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "dedup",
            "label": "Remove duplicate reads",
            "doc": "Write retained representatives to stdout. Compare their record count with summary.after_filtering.total_reads.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in1"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "stdout"
              },
              {
                "input": "out1"
              },
              {
                "input": "in2"
              },
              {
                "input": "out2"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "merge"
              },
              {
                "input": "merged_out"
              },
              {
                "input": "include_unmerged"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "detect_adapter_for_pe"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "overrepresentation_analysis"
              },
              {
                "input": "overrepresentation_sampling"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "in1"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "stdout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write retained representatives to stdout. Compare their record count with summary.after_filtering.total_reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in1"
                    },
                    "value": {
                      "class": "File",
                      "location": "duplicates.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dedup"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dup_calc_accuracy"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dedup",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "in1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "dedup"
                          }
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "stdout"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With --stdout, passing FASTQ is uncompressed. Ordinary paired reads alternate. Merged records stream when --merged_out is omitted. A named merged file receives them if both destinations are set.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the filter tallies, warnings and progress on stderr. A native configuration or input-file error produces a nonzero exit.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "qc",
            "label": "Per-sample QC reports",
            "doc": "Default fastp.json and fastp.html are created in the working directory. --json and --html override their paths. The JSON summary counts input ends for ordinary paired input. A merged output record represents one pair, and filtering_result.passed_filter_reads can count both contributing ends. For deduplication compare summary.after_filtering.total_reads with the retained FASTQ. Orphan and failed FASTQ files have separate records.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "reads",
            "label": "Read products",
            "doc": "Named FASTQ files, when requested, contain the selected single, paired, merged, orphan, overlap or failed records. Each FASTQ record spans four lines.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "parts",
            "label": "Numbered FASTQ files",
            "doc": "Inspect all numbered parts together. Rollover at a processing boundary can yield uneven parts even for a fixed number or a line target.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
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
      "label": "Preprocess a FASTQ stream",
      "doc": "Provide a finite single-end or interleaved FASTQ stream through the stream_source file adapter. The native CLI reads --stdin directly. The JSON summary counts input ends for ordinary paired input. A merged output record represents one pair, and filtering_result.passed_filter_reads can count both contributing ends. For deduplication compare summary.after_filtering.total_reads with the retained FASTQ. Orphan and failed FASTQ files have separate records. Use separate writable names for data and reports. With no read output selected, the default reports are fastp.json and fastp.html.",
      "baseCommand": [
        "taf-fastp",
        "fastp",
        "--stdin"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "FASTQ supplying standard input",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Redirect this local file to the program's standard input.\nValue: A finite uncompressed single-end or interleaved FASTQ file.\nIf omitted: This CWL adapter requires a file. The shell CLI can receive a finite pipe.\nConditions: Use --interleaved_in for paired records. Native adapter inference and fixed-count splitting require seekable processing.\nExample: Select reads.fq as the finite source."
        },
        {
          "id": "out1",
          "label": "Read 1 output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--out1",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write passing single-end or first-mate records.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: Reports can be generated without writing clean FASTQ.\nConditions: For separate passing pairs also set --out2. Streaming ignores this filename. In merge mode a lone --out1 can name the merged file.\nExample: Pass --out1 clean.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out1",
            "short": "-o"
          }
        },
        {
          "id": "out2",
          "label": "Read 2 output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--out2",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write passing second mates in pair order.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: With no read destinations the tool can report only.\nConditions: For ordinary paired output set both destinations to different names. Streaming ignores this filename.\nExample: Pass --out2 clean_R2.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out2",
            "short": "-O"
          }
        },
        {
          "id": "unpaired1",
          "label": "Surviving mate 1",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--unpaired1",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep first mates whose second mate failed filtering.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: These surviving reads are discarded.\nConditions: Applies to paired reads. Split mode and --include_unmerged merging ignore this separate stream.\nExample: Pass --unpaired1 orphans_R1.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unpaired1"
          }
        },
        {
          "id": "unpaired2",
          "label": "Surviving mate 2",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--unpaired2",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep second mates whose first mate failed filtering.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: Uses --unpaired1 when that file is set. Otherwise the surviving mates are discarded.\nConditions: Set both orphan paths to the same name to combine them. Use a separate name from the paired destinations.\nExample: Pass --unpaired2 orphans_R2.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unpaired2"
          }
        },
        {
          "id": "overlapped_out",
          "label": "Exactly matching overlaps",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--overlapped_out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write aligned overlap segments with no base mismatches for paired inputs.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: No separate overlap FASTQ is written.\nConditions: This output can contain segments from pairs that do not appear in the clean paired files.\nExample: Pass --overlapped_out overlaps.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overlapped_out"
          }
        },
        {
          "id": "failed_out",
          "label": "Failed reads",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--failed_out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep failed FASTQ records with a reason appended to the read name.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: Failed records are discarded.\nConditions: The retained mates and reasons depend on the selected paired/orphan outputs. Use a distinct filename.\nExample: Pass --failed_out failed.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--failed_out"
          }
        },
        {
          "id": "merge",
          "label": "Merge overlapping pairs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--merge"
          },
          "doc": "Purpose: Combine overlapping paired reads and apply overlap correction.\nValue: Enable this switch without an operand.\nIf omitted: Reads stay separate.\nConditions: Supply paired input and choose a merged file or stdout. With both, the merged FASTQ goes to the file. A lone --out1 is supported by the compatibility path. Splitting is incompatible.\nExample: Enable --merge.",
          "taffish:cli": {
            "origin": "local",
            "long": "--merge",
            "short": "-m"
          }
        },
        {
          "id": "merged_out",
          "label": "Merged FASTQ",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--merged_out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write combined records from overlapping mates.\nValue: One writable output pathname inside the job. A .gz FASTQ name requests gzip compression.\nIf omitted: Use --stdout for merged reads or use the lone --out1 compatibility path.\nConditions: Effective with --merge. Use a filename distinct from other FASTQ outputs. With both --merged_out and --stdout, read this named file. The tested stdout stream was empty.\nExample: Pass --merged_out merged.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--merged_out"
          }
        },
        {
          "id": "include_unmerged",
          "label": "Include unmerged reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--include_unmerged"
          },
          "doc": "Purpose: Add passing unmerged or unpaired reads to the merged destination.\nValue: Enable this switch without an operand.\nIf omitted: Only successful merges go to the merged destination.\nConditions: In merge mode this suppresses separate --out1, --out2 and orphan files. Inspect record names and lengths to distinguish products.\nExample: Enable --include_unmerged.",
          "taffish:cli": {
            "origin": "local",
            "long": "--include_unmerged"
          }
        },
        {
          "id": "phred64",
          "label": "Phred+64 input",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--phred64"
          },
          "doc": "Purpose: Decode qualities with the Phred+64 offset and write Phred+33 qualities.\nValue: Enable this switch without an operand.\nIf omitted: Reads use the Phred+33 offset.\nConditions: Select this only for input already encoded as Phred+64.\nExample: Enable --phred64.",
          "taffish:cli": {
            "origin": "local",
            "long": "--phred64",
            "short": "-6"
          }
        },
        {
          "id": "compression",
          "label": "Gzip compression level",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--compression"
          },
          "doc": "Purpose: Set the compression level for gzipped FASTQ output.\nValue: Integer from 1 (fastest) to 9 (smallest).\nIf omitted: The native level is 4.\nConditions: Affects gzipped files. Streamed FASTQ is uncompressed.\nExample: Pass --compression 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compression",
            "short": "-z"
          }
        },
        {
          "id": "stdout",
          "label": "Stream clean FASTQ",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--stdout"
          },
          "doc": "Purpose: Send passing single-end, interleaved paired, or merged FASTQ to stdout.\nValue: Enable this switch without an operand.\nIf omitted: Reads go to the named destinations, if supplied.\nConditions: The program ignores ordinary --out1 and --out2. In merge mode leave --merged_out unset to send merged records to stdout. With both destinations the file receives the records. Splitting is incompatible with streaming.\nExample: Enable --stdout.",
          "taffish:cli": {
            "origin": "local",
            "long": "--stdout"
          }
        },
        {
          "id": "interleaved_in",
          "label": "Interleaved pairs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--interleaved_in"
          },
          "doc": "Purpose: Treat alternating records as the first and second mates.\nValue: Enable this switch without an operand.\nIf omitted: One input is treated as single-end.\nConditions: Use one input file or stream with alternating mates. A separately supplied --in2 is rejected.\nExample: Enable --interleaved_in.",
          "taffish:cli": {
            "origin": "local",
            "long": "--interleaved_in"
          }
        },
        {
          "id": "reads_to_process",
          "label": "Input record limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--reads_to_process"
          },
          "doc": "Purpose: Stop after the requested number of single reads or pairs.\nValue: Nonnegative integer. Zero processes the whole input.\nIf omitted: All reads or pairs are processed.\nConditions: The limit counts pairs for paired input, while the ordinary summary counts individual ends.\nExample: Pass --reads_to_process 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads_to_process"
          }
        },
        {
          "id": "dont_overwrite",
          "label": "Protect existing outputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--dont_overwrite"
          },
          "doc": "Purpose: Check the requested output and report names before writing.\nValue: Enable this switch without an operand.\nIf omitted: Existing output files may be replaced.\nConditions: The check includes the default fastp.json and fastp.html. Use a fresh output directory for split parts.\nExample: Enable --dont_overwrite.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dont_overwrite"
          }
        },
        {
          "id": "fix_mgi_id",
          "label": "Normalize MGI identifiers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--fix_mgi_id"
          },
          "doc": "Purpose: Rewrite supported MGI-style read identifiers for downstream name compatibility.\nValue: Enable this switch without an operand.\nIf omitted: Read identifiers keep their input form.\nConditions: Relevant to MGI-formatted headers. Other optional naming operations, including UMI tagging, have separate effects.\nExample: Enable --fix_mgi_id.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fix_mgi_id"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Emit extra processing progress on stderr.\nValue: Enable this switch without an operand.\nIf omitted: Normal diagnostic summaries are written.\nConditions: The extra progress messages are periodic. A tiny input can finish before a periodic message is emitted.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-V"
          }
        },
        {
          "id": "disable_adapter_trimming",
          "label": "Disable adapter trimming",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--disable_adapter_trimming"
          },
          "doc": "Purpose: Turn off native adapter trimming.\nValue: Enable this switch without an operand.\nIf omitted: Adapter trimming is enabled.\nConditions: Fixed-end trimming and the independent quality filters still follow their own settings.\nExample: Enable --disable_adapter_trimming.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable_adapter_trimming",
            "short": "-A"
          }
        },
        {
          "id": "adapter_sequence",
          "label": "Read 1 adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--adapter_sequence",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Specify the known adapter to trim from the first mate.\nValue: The literal auto or an uppercase A/C/G/T sequence of at least four bases.\nIf omitted: File-based single-end data can be examined for an adapter. Paired data uses overlap analysis unless detection is enabled.\nConditions: Use the sequence already present in the input library. Explicit mate adapters also provide a fallback for paired reads lacking a usable overlap.\nExample: Pass --adapter_sequence CTGAGTCTGATC.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapter_sequence",
            "short": "-a"
          }
        },
        {
          "id": "adapter_sequence_r2",
          "label": "Read 2 adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--adapter_sequence_r2",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Specify the known adapter to trim from the second mate.\nValue: The literal auto or an uppercase A/C/G/T sequence of at least four bases.\nIf omitted: With an explicit read 1 adapter and no paired auto-detection this release inherits the read 1 adapter. Otherwise it starts in auto mode.\nConditions: Use the sequence already present in the input library. Explicit mate adapters also provide a fallback for paired reads lacking a usable overlap.\nExample: Pass --adapter_sequence_r2 CTGAGTCTGATC.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapter_sequence_r2"
          }
        },
        {
          "id": "adapter_fasta",
          "label": "Additional adapter FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--adapter_fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a set of adapter sequences for trimming both mate directions.\nValue: One local FASTA of adapter records.\nIf omitted: The program uses its configured single sequences or detection.\nConditions: Duplicate sequences are deduplicated and records shorter than six bases are skipped.\nExample: Pass --adapter_fasta adapters.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapter_fasta"
          }
        },
        {
          "id": "allow_gap_overlap_trimming",
          "label": "Allow a gap in overlap trimming",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--allow_gap_overlap_trimming"
          },
          "doc": "Purpose: Allow up to one gap in a paired overlap when trimming adapters.\nValue: Enable this switch without an operand.\nIf omitted: Overlap-based adapter trimming uses the ungapped path.\nConditions: Affects paired overlap trimming with adapter trimming enabled.\nExample: Enable --allow_gap_overlap_trimming.",
          "taffish:cli": {
            "origin": "local",
            "long": "--allow_gap_overlap_trimming"
          }
        },
        {
          "id": "dimer_max_len",
          "label": "Adapter dimer length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--dimer_max_len"
          },
          "doc": "Purpose: Classify an adapter-trimmed read at or below this length as an adapter dimer.\nValue: Integer length in bases.\nIf omitted: The threshold is 2 bases.\nConditions: The classification requires adapter evidence. Inspect filtering_result.adapter_dimer_reads in the JSON.\nExample: Pass --dimer_max_len 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dimer_max_len"
          }
        },
        {
          "id": "trim_front1",
          "label": "Read 1 front trim",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--trim_front1"
          },
          "doc": "Purpose: Remove a fixed number of bases from the start of read 1.\nValue: Nonnegative number of bases. If front plus tail exceeds the read length, that read does not survive trimming.\nIf omitted: The native starting value is zero.\nConditions: Applies to single-end reads and to mate 1.\nExample: Pass --trim_front1 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_front1",
            "short": "-f"
          }
        },
        {
          "id": "trim_tail1",
          "label": "Read 1 tail trim",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--trim_tail1"
          },
          "doc": "Purpose: Remove a fixed number of bases from the end of read 1.\nValue: Nonnegative number of bases. If front plus tail exceeds the read length, that read does not survive trimming.\nIf omitted: The native starting value is zero.\nConditions: Applies to single-end reads and to mate 1.\nExample: Pass --trim_tail1 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_tail1",
            "short": "-t"
          }
        },
        {
          "id": "max_len1",
          "label": "Read 1 maximum length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--max_len1"
          },
          "doc": "Purpose: Shorten longer reads at the tail of read 1.\nValue: Integer length in bases. Zero leaves the length uncapped.\nIf omitted: The native starting value is zero.\nConditions: Applies to single-end reads and to mate 1.\nExample: Pass --max_len1 40.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_len1",
            "short": "-b"
          }
        },
        {
          "id": "trim_front2",
          "label": "Read 2 front trim",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--trim_front2"
          },
          "doc": "Purpose: Remove a fixed number of bases from the start of read 2.\nValue: Nonnegative number of bases. If front plus tail exceeds the read length, that read does not survive trimming.\nIf omitted: Inherits the matching read 1 setting unless explicitly supplied.\nConditions: Applies to mate 2 of paired input.\nExample: Pass --trim_front2 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_front2",
            "short": "-F"
          }
        },
        {
          "id": "trim_tail2",
          "label": "Read 2 tail trim",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--trim_tail2"
          },
          "doc": "Purpose: Remove a fixed number of bases from the end of read 2.\nValue: Nonnegative number of bases. If front plus tail exceeds the read length, that read does not survive trimming.\nIf omitted: Inherits the matching read 1 setting unless explicitly supplied.\nConditions: Applies to mate 2 of paired input.\nExample: Pass --trim_tail2 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_tail2",
            "short": "-T"
          }
        },
        {
          "id": "max_len2",
          "label": "Read 2 maximum length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--max_len2"
          },
          "doc": "Purpose: Shorten longer reads at the tail of read 2.\nValue: Integer length in bases. Zero leaves the length uncapped.\nIf omitted: Inherits the matching read 1 setting unless explicitly supplied.\nConditions: Applies to mate 2 of paired input.\nExample: Pass --max_len2 40.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_len2",
            "short": "-B"
          }
        },
        {
          "id": "dedup",
          "label": "Remove duplicate reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--dedup"
          },
          "doc": "Purpose: Suppress duplicate single reads or duplicate pairs from the returned FASTQ.\nValue: Enable this switch without an operand.\nIf omitted: Duplication may be estimated, but duplicate records stay in the output.\nConditions: The filtering_result.passed_filter_reads count can exceed the records retained after deduplication. See summary.after_filtering and the FASTQ.\nExample: Enable --dedup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dedup",
            "short": "-D"
          }
        },
        {
          "id": "dup_calc_accuracy",
          "label": "Duplication accuracy level",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--dup_calc_accuracy"
          },
          "doc": "Purpose: Choose the memory/accuracy tier used for duplication evaluation.\nValue: Integer level 1 through 6. Out-of-range explicit values are clamped to these endpoints.\nIf omitted: The default is 1 for estimation and 3 for deduplication.\nConditions: The published help lists nominal memory tiers from 1 to 32 GB. This audit used tier 1.\nExample: Pass --dup_calc_accuracy 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dup_calc_accuracy"
          }
        },
        {
          "id": "dont_eval_duplication",
          "label": "Skip duplication estimates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--dont_eval_duplication"
          },
          "doc": "Purpose: Turn off the duplication-estimation pass.\nValue: Enable this switch without an operand.\nIf omitted: The native program estimates duplication.\nConditions: --dedup still enables the duplicate detector. Without either estimate or removal the JSON may omit the duplication section.\nExample: Enable --dont_eval_duplication.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dont_eval_duplication"
          }
        },
        {
          "id": "trim_poly_g",
          "label": "Force poly-G trimming",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--trim_poly_g"
          },
          "doc": "Purpose: Trim terminal poly-G runs even without automatic instrument detection.\nValue: Enable this switch without an operand.\nIf omitted: The tool may enable poly-G trimming after detecting certain instrument identifiers in file input.\nConditions: Mutually exclusive with --disable_trim_poly_g.\nExample: Enable --trim_poly_g.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_poly_g",
            "short": "-g"
          }
        },
        {
          "id": "poly_g_min_len",
          "label": "Minimum poly-G run",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--poly_g_min_len"
          },
          "doc": "Purpose: Set the minimum tail run length considered by poly-G trimming.\nValue: An integer count of bases.\nIf omitted: The threshold is 10 bases.\nConditions: Used when the corresponding trimming mode is active.\nExample: Pass --poly_g_min_len 8.",
          "taffish:cli": {
            "origin": "local",
            "long": "--poly_g_min_len"
          }
        },
        {
          "id": "disable_trim_poly_g",
          "label": "Disable poly-G trimming",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--disable_trim_poly_g"
          },
          "doc": "Purpose: Switch off poly-G trimming including the automatic mode.\nValue: Enable this switch without an operand.\nIf omitted: Instrument detection can enable trimming for supported file input.\nConditions: Mutually exclusive with --trim_poly_g.\nExample: Enable --disable_trim_poly_g.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable_trim_poly_g",
            "short": "-G"
          }
        },
        {
          "id": "trim_poly_x",
          "label": "Trim homopolymer tails",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--trim_poly_x"
          },
          "doc": "Purpose: Remove terminal runs of a repeated base.\nValue: Enable this switch without an operand.\nIf omitted: Poly-X trimming is disabled.\nConditions: This is independent of selecting or disabling the special poly-G rule.\nExample: Enable --trim_poly_x.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim_poly_x",
            "short": "-x"
          }
        },
        {
          "id": "poly_x_min_len",
          "label": "Minimum poly-X run",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--poly_x_min_len"
          },
          "doc": "Purpose: Set the minimum tail run length considered by poly-X trimming.\nValue: An integer count of bases.\nIf omitted: The threshold is 10 bases.\nConditions: Used when the corresponding trimming mode is active.\nExample: Pass --poly_x_min_len 8.",
          "taffish:cli": {
            "origin": "local",
            "long": "--poly_x_min_len"
          }
        },
        {
          "id": "cut_front",
          "label": "Trim low-quality front",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--cut_front"
          },
          "doc": "Purpose: Scan from the front and trim until a passing window is reached.\nValue: Enable this switch without an operand.\nIf omitted: This quality-cutting pass is disabled.\nConditions: Use shared window/threshold settings or the corresponding direction-specific overrides.\nExample: Enable --cut_front.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_front",
            "short": "-5"
          }
        },
        {
          "id": "cut_tail",
          "label": "Trim low-quality tail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--cut_tail"
          },
          "doc": "Purpose: Scan from the tail and trim until a passing window is reached.\nValue: Enable this switch without an operand.\nIf omitted: This quality-cutting pass is disabled.\nConditions: Use shared window/threshold settings or the corresponding direction-specific overrides.\nExample: Enable --cut_tail.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_tail",
            "short": "-3"
          }
        },
        {
          "id": "cut_right",
          "label": "Cut at first low-quality window",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--cut_right"
          },
          "doc": "Purpose: Scan from the front and remove the first failing window and the remainder to its right.\nValue: Enable this switch without an operand.\nIf omitted: This quality-cutting pass is disabled.\nConditions: Use shared window/threshold settings or the corresponding direction-specific overrides.\nExample: Enable --cut_right.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_right",
            "short": "-r"
          }
        },
        {
          "id": "cut_window_size",
          "label": "Shared window width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--cut_window_size"
          },
          "doc": "Purpose: Set the window width for quality-window cutting.\nValue: Integer from 1 to 1000 bases.\nIf omitted: The built-in setting is 4.\nConditions: Only changes cutting when a quality-cutting pass is selected.\nExample: Pass --cut_window_size 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_window_size",
            "short": "-W"
          }
        },
        {
          "id": "cut_mean_quality",
          "label": "Shared mean quality threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--cut_mean_quality"
          },
          "doc": "Purpose: Set the mean quality threshold for quality-window cutting.\nValue: Integer Phred score from 1 to 30 while any cutting pass is active.\nIf omitted: The built-in setting is 20.\nConditions: Explicit values are checked when any quality-cutting pass runs. The binary rejects 31 despite help text that gives an upper bound of 36.\nExample: Pass --cut_mean_quality 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_mean_quality",
            "short": "-M"
          }
        },
        {
          "id": "cut_front_window_size",
          "label": "Front window width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--cut_front_window_size"
          },
          "doc": "Purpose: Set the window width for the front cutting pass.\nValue: Integer from 1 to 1000 bases.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Only changes cutting when a quality-cutting pass is selected.\nExample: Pass --cut_front_window_size 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_front_window_size"
          }
        },
        {
          "id": "cut_front_mean_quality",
          "label": "Front mean quality threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "--cut_front_mean_quality"
          },
          "doc": "Purpose: Set the mean quality threshold for the front cutting pass.\nValue: Integer Phred score from 1 to 30 while any cutting pass is active.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Explicit values are checked when any quality-cutting pass runs. The binary rejects 31 despite help text that gives an upper bound of 36.\nExample: Pass --cut_front_mean_quality 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_front_mean_quality"
          }
        },
        {
          "id": "cut_tail_window_size",
          "label": "Tail window width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--cut_tail_window_size"
          },
          "doc": "Purpose: Set the window width for the tail cutting pass.\nValue: Integer from 1 to 1000 bases.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Only changes cutting when a quality-cutting pass is selected.\nExample: Pass --cut_tail_window_size 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_tail_window_size"
          }
        },
        {
          "id": "cut_tail_mean_quality",
          "label": "Tail mean quality threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--cut_tail_mean_quality"
          },
          "doc": "Purpose: Set the mean quality threshold for the tail cutting pass.\nValue: Integer Phred score from 1 to 30 while any cutting pass is active.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Explicit values are checked when any quality-cutting pass runs. The binary rejects 31 despite help text that gives an upper bound of 36.\nExample: Pass --cut_tail_mean_quality 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_tail_mean_quality"
          }
        },
        {
          "id": "cut_right_window_size",
          "label": "Right window width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "--cut_right_window_size"
          },
          "doc": "Purpose: Set the window width for the right cutting pass.\nValue: Integer from 1 to 1000 bases.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Only changes cutting when a quality-cutting pass is selected.\nExample: Pass --cut_right_window_size 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_right_window_size"
          }
        },
        {
          "id": "cut_right_mean_quality",
          "label": "Right mean quality threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--cut_right_mean_quality"
          },
          "doc": "Purpose: Set the mean quality threshold for the right cutting pass.\nValue: Integer Phred score from 1 to 30 while any cutting pass is active.\nIf omitted: Inherits the shared setting when omitted.\nConditions: Explicit values are checked when any quality-cutting pass runs. The binary rejects 31 despite help text that gives an upper bound of 36.\nExample: Pass --cut_right_mean_quality 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_right_mean_quality"
          }
        },
        {
          "id": "disable_quality_filtering",
          "label": "Disable quality filtering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "--disable_quality_filtering"
          },
          "doc": "Purpose: Bypass the quality-based read filter.\nValue: Enable this switch without an operand.\nIf omitted: Quality filtering is enabled.\nConditions: Length and complexity filtering, optional cutting, and other steps keep their own settings.\nExample: Enable --disable_quality_filtering.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable_quality_filtering",
            "short": "-Q"
          }
        },
        {
          "id": "qualified_quality_phred",
          "label": "Qualified-base threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--qualified_quality_phred"
          },
          "doc": "Purpose: Count bases below this score as unqualified.\nValue: Integer Phred score from 0 to 93.\nIf omitted: The threshold is Q15.\nConditions: Used by the quality filter with --unqualified_percent_limit.\nExample: Pass --qualified_quality_phred 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--qualified_quality_phred",
            "short": "-q"
          }
        },
        {
          "id": "unqualified_percent_limit",
          "label": "Allowed low-quality bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--unqualified_percent_limit"
          },
          "doc": "Purpose: Set the maximum permitted percentage of unqualified bases in each read.\nValue: Integer percentage from 0 to 100.\nIf omitted: The limit is 40 percent.\nConditions: Bases below the qualified-quality threshold count toward this limit.\nExample: Pass --unqualified_percent_limit 30.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unqualified_percent_limit",
            "short": "-u"
          }
        },
        {
          "id": "n_base_limit",
          "label": "Ambiguous-base limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 52,
            "prefix": "--n_base_limit"
          },
          "doc": "Purpose: Discard a read when its number of N bases exceeds the limit.\nValue: Integer from 0 to 50 bases.\nIf omitted: The limit is 5 N bases.\nConditions: Part of native quality filtering.\nExample: Pass --n_base_limit 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--n_base_limit",
            "short": "-n"
          }
        },
        {
          "id": "average_qual",
          "label": "Minimum average quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "--average_qual"
          },
          "doc": "Purpose: Discard a read if its average quality falls below this value.\nValue: Integer Phred score from 0 to 93.\nIf omitted: Zero imposes no average-quality filter.\nConditions: Used when quality filtering is active.\nExample: Pass --average_qual 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--average_qual",
            "short": "-e"
          }
        },
        {
          "id": "disable_length_filtering",
          "label": "Disable length filtering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--disable_length_filtering"
          },
          "doc": "Purpose: Bypass the read-length filter.\nValue: Enable this switch without an operand.\nIf omitted: Length filtering is enabled.\nConditions: Other filtering and trimming steps remain individually selectable.\nExample: Enable --disable_length_filtering.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable_length_filtering",
            "short": "-L"
          }
        },
        {
          "id": "length_required",
          "label": "Minimum retained length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "--length_required"
          },
          "doc": "Purpose: Discard shorter reads after trimming.\nValue: Nonnegative integer length in bases.\nIf omitted: The minimum is 15 bases.\nConditions: This release accepts zero. With length filtering disabled, the length threshold does not remove reads.\nExample: Pass --length_required 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--length_required",
            "short": "-l"
          }
        },
        {
          "id": "length_limit",
          "label": "Maximum retained length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "--length_limit"
          },
          "doc": "Purpose: Discard reads longer than the configured limit.\nValue: An integer number of bases. Zero means unlimited.\nIf omitted: No upper bound is imposed.\nConditions: This filter discards long reads. The --max_len1 and --max_len2 settings trim their tails.\nExample: Pass --length_limit 75.",
          "taffish:cli": {
            "origin": "local",
            "long": "--length_limit"
          }
        },
        {
          "id": "low_complexity_filter",
          "label": "Filter low-complexity reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 57,
            "prefix": "--low_complexity_filter"
          },
          "doc": "Purpose: Discard reads with too few changes between adjacent bases.\nValue: Enable this switch without an operand.\nIf omitted: This filter is disabled.\nConditions: The threshold is the percentage of adjacent base pairs that differ.\nExample: Enable --low_complexity_filter.",
          "taffish:cli": {
            "origin": "local",
            "long": "--low_complexity_filter",
            "short": "-y"
          }
        },
        {
          "id": "complexity_threshold",
          "label": "Minimum complexity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 58,
            "prefix": "--complexity_threshold"
          },
          "doc": "Purpose: Set the minimum fraction of adjacent base transitions required to pass.\nValue: An integer percentage from 0 to 100. The release clamps values outside this percentage range.\nIf omitted: The threshold is 30 percent.\nConditions: Used when --low_complexity_filter is enabled.\nExample: Pass --complexity_threshold 25.",
          "taffish:cli": {
            "origin": "local",
            "long": "--complexity_threshold",
            "short": "-Y"
          }
        },
        {
          "id": "filter_by_index1",
          "label": "Excluded first indexes",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 59,
            "prefix": "--filter_by_index1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the first barcode list used to exclude matching reads.\nValue: One uncompressed text file with one uppercase A/C/G/T barcode per line.\nIf omitted: No list is loaded for this index.\nConditions: The barcode is read from the sequencing read header. Set --filter_by_index_threshold to adjust the allowed difference.\nExample: Pass --filter_by_index1 index1.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--filter_by_index1"
          }
        },
        {
          "id": "filter_by_index2",
          "label": "Excluded second indexes",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 60,
            "prefix": "--filter_by_index2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the second barcode list used to exclude matching reads.\nValue: One uncompressed text file with one uppercase A/C/G/T barcode per line.\nIf omitted: No list is loaded for this index.\nConditions: The barcode is read from the sequencing read header. Set --filter_by_index_threshold to adjust the allowed difference.\nExample: Pass --filter_by_index2 index2.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--filter_by_index2"
          }
        },
        {
          "id": "filter_by_index_threshold",
          "label": "Index mismatch allowance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 61,
            "prefix": "--filter_by_index_threshold"
          },
          "doc": "Purpose: Allow this many base differences when evaluating an excluded index.\nValue: An integer mismatch count.\nIf omitted: Zero requires an exact match.\nConditions: Supply at least one index list to activate index filtering.\nExample: Pass --filter_by_index_threshold 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--filter_by_index_threshold"
          }
        },
        {
          "id": "correction",
          "label": "Correct overlapping mates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 62,
            "prefix": "--correction"
          },
          "doc": "Purpose: Allow quality-based base correction in a paired overlap.\nValue: Enable this switch without an operand.\nIf omitted: Correction is off except that merging enables it automatically.\nConditions: In single-end mode the release prints a warning and ignores the switch.\nExample: Enable --correction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--correction",
            "short": "-c"
          }
        },
        {
          "id": "overlap_len_require",
          "label": "Minimum overlap length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 63,
            "prefix": "--overlap_len_require"
          },
          "doc": "Purpose: Set the shortest acceptable mate overlap for paired overlap analysis.\nValue: An integer number of bases.\nIf omitted: The native starting value is 30.\nConditions: Affects overlap-based pairing, trimming, correction and merging.\nExample: Pass --overlap_len_require 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overlap_len_require"
          }
        },
        {
          "id": "overlap_diff_limit",
          "label": "Allowed overlap mismatches",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 64,
            "prefix": "--overlap_diff_limit"
          },
          "doc": "Purpose: Set the maximum absolute mismatch count for paired overlap analysis.\nValue: An integer count of mismatching bases.\nIf omitted: The native starting value is 5.\nConditions: Affects overlap-based pairing, trimming, correction and merging.\nExample: Pass --overlap_diff_limit 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overlap_diff_limit"
          }
        },
        {
          "id": "overlap_diff_percent_limit",
          "label": "Allowed mismatch percentage",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 65,
            "prefix": "--overlap_diff_percent_limit"
          },
          "doc": "Purpose: Set the maximum percentage of mismatches for paired overlap analysis.\nValue: An integer percentage from 0 to 100.\nIf omitted: The native starting value is 20.\nConditions: Affects overlap-based pairing, trimming, correction and merging.\nExample: Pass --overlap_diff_percent_limit 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overlap_diff_percent_limit"
          }
        },
        {
          "id": "umi",
          "label": "Enable UMI extraction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 66,
            "prefix": "--umi"
          },
          "doc": "Purpose: Move the selected molecular identifier into the read name.\nValue: Enable this switch without an operand.\nIf omitted: Read names receive no UMI annotation.\nConditions: Set --umi_loc. A read-derived identifier also needs a positive --umi_len.\nExample: Enable --umi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi",
            "short": "-U"
          }
        },
        {
          "id": "umi_loc",
          "label": "UMI location",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "index1",
                "index2",
                "read1",
                "read2",
                "per_index",
                "per_read"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 67,
            "prefix": "--umi_loc"
          },
          "doc": "Purpose: Select the indexed header field or the read end from which to extract the identifier.\nValue: index1/index2 select header indexes, read1/read2 select leading bases, and per_index/per_read combine the available index or read identifiers.\nIf omitted: UMI processing without a location fails.\nConditions: This form emits the lowercase native names. index2 and read2 require paired input.\nExample: Pass --umi_loc read1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi_loc"
          }
        },
        {
          "id": "umi_len",
          "label": "Read-derived UMI length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 68,
            "prefix": "--umi_len"
          },
          "doc": "Purpose: Extract leading read bases as the UMI.\nValue: Integer from 1 to 100 bases for a read-derived UMI.\nIf omitted: The native value is zero, which cannot supply a read-derived UMI.\nConditions: Use for read1, read2 or per_read. A positive length is invalid for a header-index location.\nExample: Pass --umi_len 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi_len"
          }
        },
        {
          "id": "umi_prefix",
          "label": "UMI prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 69,
            "prefix": "--umi_prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Prefix the UMI written in the read name.\nValue: Fewer than ten alphanumeric characters.\nIf omitted: The UMI has no prefix.\nConditions: When a prefix is set, fastp joins it to the identifier with an underscore.\nExample: Pass --umi_prefix U.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi_prefix"
          }
        },
        {
          "id": "umi_skip",
          "label": "Bases to skip after UMI",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--umi_skip"
          },
          "doc": "Purpose: Discard additional bases immediately following a read-derived UMI.\nValue: Integer from 0 to 100 bases.\nIf omitted: No additional bases are discarded.\nConditions: A positive skip is accepted only for a read-derived location.\nExample: Pass --umi_skip 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi_skip"
          }
        },
        {
          "id": "umi_delim",
          "label": "UMI name delimiter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 71,
            "prefix": "--umi_delim",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the text separating the original read name from the UMI tag.\nValue: A delimiter string.\nIf omitted: The delimiter is a colon.\nConditions: The delimiter between the name and tag is separate from the underscore linking a UMI prefix.\nExample: Pass --umi_delim _.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi_delim"
          }
        },
        {
          "id": "json",
          "label": "JSON report path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 72,
            "prefix": "--json",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the JSON QC report at this path.\nValue: One writable report filename.\nIf omitted: The report is written to fastp.json in the working directory.\nConditions: Consult summary.before_filtering and summary.after_filtering for read and base counts, and filtering_result for filter decisions.\nExample: Pass --json run.json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--json",
            "short": "-j"
          }
        },
        {
          "id": "html",
          "label": "HTML report path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 73,
            "prefix": "--html",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the HTML QC report at this path.\nValue: One writable report filename.\nIf omitted: The report is written to fastp.html in the working directory.\nConditions: This is a human-readable report. The native short spelling -h takes a filename.\nExample: Pass --html run.html.",
          "taffish:cli": {
            "origin": "local",
            "long": "--html",
            "short": "-h"
          }
        },
        {
          "id": "report_title",
          "label": "HTML report title",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 74,
            "prefix": "--report_title",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the title displayed in the HTML QC report.\nValue: One text argument, including spaces if needed.\nIf omitted: The title is fastp report.\nConditions: This changes visible report text and does not change filtering.\nExample: Pass --report_title Unit sample QC.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report_title",
            "short": "-R"
          }
        },
        {
          "id": "thread",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 75,
            "prefix": "--thread"
          },
          "doc": "Purpose: Request processing workers for this fastp invocation.\nValue: An integer. A value below one selects one worker.\nIf omitted: The native starting count is 3.\nConditions: The packaged guide suggests starting with one to four workers. If the request exceeds both four and the CPU count visible to fastp, it is reduced to that count with a message on stderr. Fixed-count output splitting can reduce the count further.\nExample: Pass --thread 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--thread",
            "short": "-w"
          }
        },
        {
          "id": "split_by_lines",
          "label": "Split by FASTQ line count",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 76,
            "prefix": "--split_by_lines"
          },
          "doc": "Purpose: Roll over numbered FASTQ outputs using a target number of lines.\nValue: Integer at least 1000 and divisible by four. A FASTQ record has four lines.\nIf omitted: No line-based split is requested.\nConditions: Files roll over at processing boundaries. A part can exceed the target. Incompatible with fixed split count, stdout and merging.\nExample: Pass --split_by_lines 1000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--split_by_lines",
            "short": "-S"
          }
        },
        {
          "id": "split_prefix_digits",
          "label": "Numbered part prefix width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 77,
            "prefix": "--split_prefix_digits"
          },
          "doc": "Purpose: Pad sequential part numbers with leading zeros.\nValue: Integer from 0 to 10 digits. Zero disables padding.\nIf omitted: The prefix is padded to four digits.\nConditions: Used in either splitting mode. The basename follows the number and a period.\nExample: Pass --split_prefix_digits 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--split_prefix_digits",
            "short": "-d"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With --stdout, passing FASTQ is uncompressed. Ordinary paired reads alternate. Merged records stream when --merged_out is omitted. A named merged file receives them if both destinations are set.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the filter tallies, warnings and progress on stderr. A native configuration or input-file error produces a nonzero exit.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "read_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "FASTQ files in the job directory",
          "doc": "Clean, merged, orphan, failed, overlap or numbered files with conventional FASTQ suffixes. Inspect filenames and options to determine their role.",
          "outputBinding": {
            "glob": [
              "*.fq",
              "*/*.fq",
              "*.fastq",
              "*/*.fastq",
              "*.fq.gz",
              "*/*.fq.gz",
              "*.fastq.gz",
              "*/*.fastq.gz"
            ]
          }
        },
        {
          "id": "reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "QC reports in the job directory",
          "doc": "QC reports at the job root or one directory below it. Read the full per-sample JSON to verify counts.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.html",
              "*/*.html",
              "*.htm",
              "*/*.htm"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Finite uncompressed FASTQ, one record at a time or alternating mates."
        },
        "stdout": {
          "role": "mixed",
          "doc": "With --stdout, passing FASTQ is uncompressed. Ordinary paired reads alternate. Merged records stream when --merged_out is omitted. A named merged file receives them if both destinations are set."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the filter tallies, warnings and progress on stderr. A native configuration or input-file error produces a nonzero exit."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Deprecated spellings --cut_by_quality5, --cut_by_quality3 and --cut_by_quality_aggressive are documented in the native help. On this release --cut_by_quality3 applies the front cut even though its warning names the tail. Use --cut_tail for the trailing end. The legacy --discard_unmerged switch has no effect.",
          "The CWL file adapter supplies stdin. The fixed --stdin replaces --in1/--in2. Fixed-count splitting is rejected in stdin mode. Paired adapter discovery and the evaluation pass for overrepresented fragments require seekable file input."
        ],
        "missingOutputs": [
          "Names outside these suffixes, deeper or external directories and reports written beside staged inputs require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Ordinary one- and four-worker processing on the pinned image. Checked each retained read and QC total for file and stream inputs. Higher actual worker counts were not exercised."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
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
            "key": "sources",
            "label": "Input and output",
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "out1"
              },
              {
                "input": "out2"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "stdout"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "thread"
              }
            ]
          },
          {
            "key": "adapters",
            "label": "Adapter and fixed-end trimming",
            "inputs": [
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              }
            ]
          },
          {
            "key": "quality",
            "label": "Quality and length filters",
            "inputs": [
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              }
            ]
          },
          {
            "key": "windows",
            "label": "Sliding windows and homopolymers",
            "inputs": [
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              }
            ]
          },
          {
            "key": "pairs",
            "label": "Paired overlap and merging",
            "inputs": [
              {
                "input": "merge"
              },
              {
                "input": "merged_out"
              },
              {
                "input": "include_unmerged"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              }
            ]
          },
          {
            "key": "tags",
            "label": "UMIs and duplication",
            "inputs": [
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              }
            ]
          },
          {
            "key": "reports",
            "label": "Reports and splitting",
            "inputs": [
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "split_by_lines"
              },
              {
                "input": "split_prefix_digits"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "compression-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "compression"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "compression"
                  },
                  "value": 9
                }
              ]
            },
            "doc": "compression must fall between 1 and 9, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "compression"
              }
            }
          },
          {
            "key": "reads-to-process-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "reads_to_process"
              },
              "value": 0
            },
            "doc": "reads_to_process must be at least 0.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "reads_to_process"
              }
            }
          },
          {
            "key": "trim-front1-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "trim_front1"
              },
              "value": 0
            },
            "doc": "trim_front1 cannot be negative; the read length determines how much sequence remains.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim_front1"
              }
            }
          },
          {
            "key": "trim-front2-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "trim_front2"
              },
              "value": 0
            },
            "doc": "trim_front2 cannot be negative; the read length determines how much sequence remains.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim_front2"
              }
            }
          },
          {
            "key": "trim-tail1-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "trim_tail1"
              },
              "value": 0
            },
            "doc": "trim_tail1 cannot be negative; the read length determines how much sequence remains.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim_tail1"
              }
            }
          },
          {
            "key": "trim-tail2-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "trim_tail2"
              },
              "value": 0
            },
            "doc": "trim_tail2 cannot be negative; the read length determines how much sequence remains.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim_tail2"
              }
            }
          },
          {
            "key": "qualified-quality-phred-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "qualified_quality_phred"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "qualified_quality_phred"
                  },
                  "value": 93
                }
              ]
            },
            "doc": "qualified_quality_phred must fall between 0 and 93, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "qualified_quality_phred"
              }
            }
          },
          {
            "key": "average-qual-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "average_qual"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "average_qual"
                  },
                  "value": 93
                }
              ]
            },
            "doc": "average_qual must fall between 0 and 93, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "average_qual"
              }
            }
          },
          {
            "key": "unqualified-percent-limit-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "unqualified_percent_limit"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "unqualified_percent_limit"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "unqualified_percent_limit must fall between 0 and 100, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "unqualified_percent_limit"
              }
            }
          },
          {
            "key": "n-base-limit-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "n_base_limit"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "n_base_limit"
                  },
                  "value": 50
                }
              ]
            },
            "doc": "n_base_limit must fall between 0 and 50, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "n_base_limit"
              }
            }
          },
          {
            "key": "length-required-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "length_required"
              },
              "value": 0
            },
            "doc": "length_required must be at least 0.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "length_required"
              }
            }
          },
          {
            "key": "overlap-diff-percent-limit-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "overlap_diff_percent_limit"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "overlap_diff_percent_limit"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "overlap_diff_percent_limit must fall between 0 and 100, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "overlap_diff_percent_limit"
              }
            }
          },
          {
            "key": "cut-mean-quality-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_mean_quality"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_mean_quality"
                  },
                  "value": 30
                }
              ]
            },
            "doc": "cut_mean_quality must fall between 1 and 30, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_mean_quality"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-window-size-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_window_size"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_window_size"
                  },
                  "value": 1000
                }
              ]
            },
            "doc": "cut_window_size must fall between 1 and 1000, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_window_size"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-front-mean-quality-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_front_mean_quality"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_front_mean_quality"
                  },
                  "value": 30
                }
              ]
            },
            "doc": "cut_front_mean_quality must fall between 1 and 30, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_front_mean_quality"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-front-window-size-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_front_window_size"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_front_window_size"
                  },
                  "value": 1000
                }
              ]
            },
            "doc": "cut_front_window_size must fall between 1 and 1000, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_front_window_size"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-tail-mean-quality-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_tail_mean_quality"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_tail_mean_quality"
                  },
                  "value": 30
                }
              ]
            },
            "doc": "cut_tail_mean_quality must fall between 1 and 30, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_tail_mean_quality"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-tail-window-size-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_tail_window_size"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_tail_window_size"
                  },
                  "value": 1000
                }
              ]
            },
            "doc": "cut_tail_window_size must fall between 1 and 1000, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_tail_window_size"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-right-mean-quality-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_right_mean_quality"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_right_mean_quality"
                  },
                  "value": 30
                }
              ]
            },
            "doc": "cut_right_mean_quality must fall between 1 and 30, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_right_mean_quality"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cut-right-window-size-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cut_right_window_size"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cut_right_window_size"
                  },
                  "value": 1000
                }
              ]
            },
            "doc": "cut_right_window_size must fall between 1 and 1000, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_right_window_size"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_front"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_tail"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "cut_right"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "split-prefix-digits-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "split_prefix_digits"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "split_prefix_digits"
                  },
                  "value": 10
                }
              ]
            },
            "doc": "split_prefix_digits must fall between 0 and 10, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "split_prefix_digits"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "split_by_lines"
                  }
                }
              ]
            }
          },
          {
            "key": "split-by-lines-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "split_by_lines"
              },
              "value": 1000
            },
            "doc": "split_by_lines must be at least 1000.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "split_by_lines"
              }
            }
          },
          {
            "key": "no-split-on-stdout",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "stdout"
                }
              }
            },
            "doc": "Numbered part files require file output.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "split_by_lines"
              }
            }
          },
          {
            "key": "no-merge-when-splitting",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "merge"
                }
              }
            },
            "doc": "Splitting and merging cannot be combined.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "split_by_lines"
              }
            }
          },
          {
            "key": "poly-g-mode",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "disable_trim_poly_g"
                }
              }
            },
            "doc": "Choose one policy for poly-G trimming.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "trim_poly_g"
              }
            }
          },
          {
            "key": "merge-needs-pairs",
            "severity": "error",
            "assert": {
              "op": "emitted",
              "ref": {
                "input": "interleaved_in"
              }
            },
            "doc": "Merging requires paired input.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "merge"
              }
            }
          },
          {
            "key": "merge-destination",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "merged_out"
                  }
                },
                {
                  "op": "emitted",
                  "ref": {
                    "input": "stdout"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out1"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out2"
                        }
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Supply a merged destination or stdout. A lone read 1 output can serve as the merged destination.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "merge"
              }
            }
          },
          {
            "key": "out1-ordinary-mate-output",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out2"
              }
            },
            "doc": "Ordinary paired FASTQ file output requires both mate filenames.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "emitted",
                  "ref": {
                    "input": "interleaved_in"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "stdout"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "merge"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "out1"
                  }
                }
              ]
            }
          },
          {
            "key": "out2-ordinary-mate-output",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out1"
              }
            },
            "doc": "Ordinary paired FASTQ file output requires both mate filenames.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "emitted",
                  "ref": {
                    "input": "interleaved_in"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "stdout"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "merge"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "out2"
                  }
                }
              ]
            }
          },
          {
            "key": "read2-output-needs-pairs",
            "severity": "error",
            "assert": {
              "op": "emitted",
              "ref": {
                "input": "interleaved_in"
              }
            },
            "doc": "A read 2 file requires paired input.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out2"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "stdout"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "distinct-mate-files",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "out1"
                },
                {
                  "input": "out2"
                }
              ]
            },
            "doc": "The two ordinary mate outputs must have different path strings.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out1"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "out2"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "stdout"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "merge"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "umi-location",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "umi_loc"
              }
            },
            "doc": "UMI extraction requires a location.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "umi"
              }
            }
          },
          {
            "key": "read-umi-length-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "umi_len"
              }
            },
            "doc": "A read-derived UMI requires an extraction length.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "emitted",
                  "ref": {
                    "input": "umi"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_loc"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_loc"
                      },
                      "value": "read1"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_loc"
                      },
                      "value": "read2"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_loc"
                      },
                      "value": "per_read"
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "umi-len-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "umi_len"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "umi_len"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "umi_len must fall between 1 and 100, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_len"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "umi"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "umi_loc"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "read1"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "read2"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "per_read"
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "umi-skip-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "umi_skip"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "umi_skip"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "umi_skip must fall between 0 and 100, inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_skip"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "umi"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "umi_loc"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "read1"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "read2"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "per_read"
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "index-umi-umi-len",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "umi_len"
              },
              "value": 0
            },
            "doc": "A header-index UMI cannot consume a positive number of read bases.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "umi"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "umi_loc"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "index1"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "index2"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "per_index"
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_len"
                  }
                }
              ]
            }
          },
          {
            "key": "index-umi-umi-skip",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "umi_skip"
              },
              "value": 0
            },
            "doc": "A header-index UMI cannot consume a positive number of read bases.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "umi"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "umi_loc"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "index1"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "index2"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_loc"
                          },
                          "value": "per_index"
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_skip"
                  }
                }
              ]
            }
          },
          {
            "key": "umi-mate2",
            "severity": "error",
            "assert": {
              "op": "emitted",
              "ref": {
                "input": "interleaved_in"
              }
            },
            "doc": "A read 2 or index 2 UMI needs paired input.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "emitted",
                  "ref": {
                    "input": "umi"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "umi_loc"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_loc"
                      },
                      "value": "index2"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_loc"
                      },
                      "value": "read2"
                    }
                  ]
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "single-report",
            "label": "Review single-end quality",
            "doc": "Inspect before/after read and base totals in JSON and inspect the HTML QC plots. This task supplies no clean-read destination.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite FASTQ through the standard-input adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect before/after read and base totals in JSON and inspect the HTML QC plots. This task supplies no clean-read destination.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Choose JSON and HTML paths and give the HTML report a title.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "json"
                    },
                    "value": "qc.json"
                  },
                  {
                    "ref": {
                      "input": "html"
                    },
                    "value": "qc.html"
                  },
                  {
                    "ref": {
                      "input": "report_title"
                    },
                    "value": "Unit sample QC"
                  }
                ]
              },
              {
                "key": "limit",
                "doc": "Read only the first two input units with one worker.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "reads_to_process"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "protected",
                "doc": "Use fresh report names and protect them against replacement.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "json"
                    },
                    "value": "new.json"
                  },
                  {
                    "ref": {
                      "input": "html"
                    },
                    "value": "new.html"
                  },
                  {
                    "ref": {
                      "input": "dont_overwrite"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single-report",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "interleaved_in"
                            }
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "stdout"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "merge"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split_by_lines"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "out1"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "single-clean",
            "label": "Write filtered single-end reads",
            "doc": "Read one single-end FASTQ, save passing records in the chosen file, and inspect the two QC reports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite FASTQ through the standard-input adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "out1"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "stdout"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "out1"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read one single-end FASTQ, save passing records in the chosen file, and inspect the two QC reports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  }
                ]
              },
              {
                "key": "four-workers",
                "doc": "Process 2,048 artificial lane records with four workers. Retrieve the whole cleaned FASTQ and confirm 2,048 retained reads in the JSON report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "lane-1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_adapter_trimming"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_trim_poly_g"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  }
                ]
              },
              {
                "key": "failed",
                "doc": "Write the discarded records and their annotated reasons separately.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "failed_out"
                    },
                    "value": "failed.fq"
                  },
                  {
                    "ref": {
                      "input": "compression"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "fixed-trim",
                "doc": "Trim the ends of each read, then cap its output length.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "trim_front1"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "trim_tail1"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "max_len1"
                    },
                    "value": 40
                  }
                ]
              },
              {
                "key": "thresholds",
                "doc": "Set the low-quality fraction, N limit and mean-quality filter for each read.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "qualified_quality_phred"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "unqualified_percent_limit"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "n_base_limit"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "average_qual"
                    },
                    "value": 15
                  }
                ]
              },
              {
                "key": "length-complexity",
                "doc": "Apply minimum and maximum lengths and the adjacent-base complexity filter.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "length_required"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "length_limit"
                    },
                    "value": 75
                  },
                  {
                    "ref": {
                      "input": "low_complexity_filter"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "complexity_threshold"
                    },
                    "value": 25
                  }
                ]
              },
              {
                "key": "phred64",
                "doc": "Convert the supplied legacy Phred+64 FASTQ to Phred+33 and keep its reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "phred64.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "phred64"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_quality_filtering"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_length_filtering"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "known-adapter",
                "doc": "Trim the specified adapter sequence and count short adapter-supported dimers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "adapters.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "adapter_sequence"
                    },
                    "value": "CTGAGTCTGATC"
                  },
                  {
                    "ref": {
                      "input": "dimer_max_len"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "adapter-list",
                "doc": "Read the additional adapter sequences from the supplied FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "adapters.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "adapter_fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "adapters.fa"
                    }
                  }
                ]
              },
              {
                "key": "poly-g",
                "doc": "Use a minimum poly-G run length of eight and leave adapter trimming off.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "tails.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "trim_poly_g"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "poly_g_min_len"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "disable_adapter_trimming"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "poly-x",
                "doc": "Enable poly-X trimming and switch off the special poly-G pass.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "tails.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "trim_poly_x"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "poly_x_min_len"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "disable_trim_poly_g"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cut-ends",
                "doc": "Trim the low-quality front and tail using shared and end-specific settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "window.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "cut_front"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cut_tail"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cut_window_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "cut_mean_quality"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "cut_front_window_size"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "cut_front_mean_quality"
                    },
                    "value": 18
                  },
                  {
                    "ref": {
                      "input": "cut_tail_window_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "cut_tail_mean_quality"
                    },
                    "value": 19
                  }
                ]
              },
              {
                "key": "cut-right",
                "doc": "Cut at the first low-quality window encountered from the left.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "window.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "cut_right"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cut_right_window_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "cut_right_mean_quality"
                    },
                    "value": 20
                  }
                ]
              },
              {
                "key": "mgi",
                "doc": "Normalize MGI-format identifiers in the supplied FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "mgi.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "fix_mgi_id"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "index",
                "doc": "Exclude records with the listed index 1 barcode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "clean.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "filter_by_index1"
                    },
                    "value": {
                      "class": "File",
                      "location": "index1.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "filter_by_index_threshold"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single-clean",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "interleaved_in"
                            }
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "stdout"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "merge"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split_by_lines"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out1"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "single-stdout",
            "label": "Stream filtered single-end reads",
            "doc": "Capture passing records as uncompressed FASTQ on stdout. Reports still go to files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite FASTQ through the standard-input adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "stdout"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "stdout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Capture passing records as uncompressed FASTQ on stdout. Reports still go to files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "one-worker-floor",
                "doc": "Set the worker request to zero. fastp uses its one-worker minimum. Capture the two passing reads and inspect the QC report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cpu-limited",
                "doc": "Request nine workers. fastp reports a reduction on stderr if it sees fewer than nine CPUs. Check the same two passing reads in the captured FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 9
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single-stdout",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "interleaved_in"
                            }
                          }
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "stdout"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "merge"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/workers-01/result.json"
            ]
          },
          {
            "key": "paired-files",
            "label": "Write passing mates to separate FASTQs",
            "doc": "Use paired input in its original record order. Retrieve both FASTQs and consult the JSON for individual-end counts.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite FASTQ through the standard-input adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "out1"
              },
              {
                "input": "out2"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "stdout"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "out1"
              },
              {
                "input": "out2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use paired input in its original record order. Retrieve both FASTQs and consult the JSON for individual-end counts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  }
                ]
              },
              {
                "key": "four-workers",
                "doc": "Process 2,048 matched pairs with four workers. Each mate FASTQ contains 2,048 records. The JSON totals count 4,096 read ends.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "lane-interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_adapter_trimming"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_trim_poly_g"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  }
                ]
              },
              {
                "key": "orphans",
                "doc": "Separate surviving mates, exact overlaps and failed reads into their respective files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  },
                  {
                    "ref": {
                      "input": "unpaired1"
                    },
                    "value": "solo1.fq"
                  },
                  {
                    "ref": {
                      "input": "unpaired2"
                    },
                    "value": "solo2.fq"
                  },
                  {
                    "ref": {
                      "input": "failed_out"
                    },
                    "value": "failed.fq"
                  },
                  {
                    "ref": {
                      "input": "overlapped_out"
                    },
                    "value": "overlaps.fq"
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  }
                ]
              },
              {
                "key": "mate-trim",
                "doc": "Set different fixed-end trimming and length caps for mate 2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  },
                  {
                    "ref": {
                      "input": "trim_tail1"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "trim_front2"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "trim_tail2"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "max_len2"
                    },
                    "value": 38
                  }
                ]
              },
              {
                "key": "overlap",
                "doc": "Use explicit overlap criteria and base correction for paired reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  },
                  {
                    "ref": {
                      "input": "correction"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "overlap_diff_limit"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "overlap_diff_percent_limit"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "allow_gap_overlap_trimming"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "explicit-adapters",
                "doc": "Supply a known adapter for each mate.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  },
                  {
                    "ref": {
                      "input": "adapter_sequence"
                    },
                    "value": "CTGAGTCTGATC"
                  },
                  {
                    "ref": {
                      "input": "adapter_sequence_r2"
                    },
                    "value": "GATCAGACTCAG"
                  }
                ]
              },
              {
                "key": "index2",
                "doc": "Exclude matching second-index barcodes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  },
                  {
                    "ref": {
                      "input": "filter_by_index2"
                    },
                    "value": {
                      "class": "File",
                      "location": "index2.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "filter_by_index_threshold"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired-files",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "interleaved_in"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "stdout"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "merge"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split_by_lines"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out1"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out2"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "paired-report",
            "label": "Review paired reads without clean FASTQs",
            "doc": "Generate paired QC reports without a FASTQ destination. The before/after ordinary read totals count both ends.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite FASTQ through the standard-input adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "interleaved_in"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Generate paired QC reports without a FASTQ destination. The before/after ordinary read totals count both ends.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired-report",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "interleaved_in"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "stdout"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "merge"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "split_by_lines"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "out1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "out2"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "paired-stdout",
            "label": "Stream both mates in alternating order",
            "doc": "Return passing pairs in a single uncompressed FASTQ stream. Capture stdout separately from diagnostic stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite FASTQ through the standard-input adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "stdout"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "stdout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Return passing pairs in a single uncompressed FASTQ stream. Capture stdout separately from diagnostic stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired-stdout",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "interleaved_in"
                          }
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "stdout"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "merge"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "merge",
            "label": "Merge overlapping mates",
            "doc": "Join overlapping mates, then inspect the merged FASTQ and the merged_and_filtered JSON section. Each merged record represents a pair.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite FASTQ through the standard-input adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "merge"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "merged_out"
              },
              {
                "input": "out1"
              },
              {
                "input": "out2"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "include_unmerged"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "stdout"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "merge"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "merged_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Join overlapping mates, then inspect the merged FASTQ and the merged_and_filtered JSON section. Each merged record represents a pair.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "merged_out"
                    },
                    "value": "merged.fq"
                  }
                ]
              },
              {
                "key": "include",
                "doc": "Send unmerged reads to the same destination as successful merges.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "merged_out"
                    },
                    "value": "all.fq"
                  },
                  {
                    "ref": {
                      "input": "include_unmerged"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "separate",
                "doc": "Use separate mate outputs for unmerged pairs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "merged_out"
                    },
                    "value": "merged.fq"
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "one.fq"
                  },
                  {
                    "ref": {
                      "input": "out2"
                    },
                    "value": "two.fq"
                  }
                ]
              },
              {
                "key": "both-destinations",
                "doc": "Observe the named output when both a merged file and stdout are selected. The merged FASTQ is in the file and the stdout stream is empty.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "merged_out"
                    },
                    "value": "merged.fq"
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-merge",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "interleaved_in"
                          }
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "merge"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "merged_out"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "merge-stdout",
            "label": "Stream merged reads",
            "doc": "Write merged FASTQ records to stdout. This release flushes the merged output buffer. With the example input, the stream contains three 70-base records and the JSON reports six passing input ends. Count complete four-line FASTQ records in the stream.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite FASTQ through the standard-input adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "merge"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "stdout"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "merged_out"
              },
              {
                "input": "include_unmerged"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "merge"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "stdout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write merged FASTQ records to stdout. This release flushes the merged output buffer. With the example input, the stream contains three 70-base records and the JSON reports six passing input ends. Count complete four-line FASTQ records in the stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_len_require"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-merge-stdout",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "interleaved_in"
                          }
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "merge"
                          }
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "stdout"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "merged_out"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "split-lines",
            "label": "Split FASTQ by a target line count",
            "doc": "Provide a multiple of four, at least 1000 lines. Rollover occurs at processing boundaries, so part lengths can exceed the target.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite FASTQ through the standard-input adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "out1"
              },
              {
                "input": "split_by_lines"
              },
              {
                "input": "split_prefix_digits"
              },
              {
                "input": "thread"
              },
              {
                "input": "out2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "out1"
              },
              {
                "input": "split_by_lines"
              },
              {
                "input": "split_prefix_digits"
              },
              {
                "input": "thread"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a multiple of four, at least 1000 lines. Rollover occurs at processing boundaries, so part lengths can exceed the target.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "many.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out1"
                    },
                    "value": "parts.fq"
                  },
                  {
                    "ref": {
                      "input": "split_by_lines"
                    },
                    "value": 1000
                  },
                  {
                    "ref": {
                      "input": "split_prefix_digits"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-split-lines",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "split_by_lines"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out1"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "merge"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "stdout"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads",
              "parts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "umi",
            "label": "Move a molecular identifier into the read name",
            "doc": "Choose the location in the existing read or header. Inspect both read names and lengths in the resulting FASTQ.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite FASTQ through the standard-input adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "stdout"
              },
              {
                "input": "out1"
              },
              {
                "input": "out2"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "merge"
              },
              {
                "input": "merged_out"
              },
              {
                "input": "include_unmerged"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "stdout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the location in the existing read or header. Inspect both read names and lengths in the resulting FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "umi"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "umi_loc"
                    },
                    "value": "read1"
                  },
                  {
                    "ref": {
                      "input": "umi_len"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "read-prefix",
                "doc": "Use the first three bases as the identifier, skip one more base and attach the U prefix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "umi"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "umi_loc"
                    },
                    "value": "read1"
                  },
                  {
                    "ref": {
                      "input": "umi_len"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "umi_skip"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "umi_prefix"
                    },
                    "value": "U"
                  },
                  {
                    "ref": {
                      "input": "umi_delim"
                    },
                    "value": "_"
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "paired-index",
                "doc": "Use the two index values in each paired FASTQ header.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "interleaved_in"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dont_eval_duplication"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "thread"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "umi"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "umi_loc"
                    },
                    "value": "per_index"
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-umi",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "umi"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "umi_loc"
                          }
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "stdout"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "dedup",
            "label": "Remove duplicate reads",
            "doc": "Write retained representatives to stdout. Compare their record count with summary.after_filtering.total_reads.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite FASTQ through the standard-input adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "stdout"
              },
              {
                "input": "out1"
              },
              {
                "input": "out2"
              },
              {
                "input": "unpaired1"
              },
              {
                "input": "unpaired2"
              },
              {
                "input": "overlapped_out"
              },
              {
                "input": "failed_out"
              },
              {
                "input": "merge"
              },
              {
                "input": "merged_out"
              },
              {
                "input": "include_unmerged"
              },
              {
                "input": "phred64"
              },
              {
                "input": "compression"
              },
              {
                "input": "interleaved_in"
              },
              {
                "input": "reads_to_process"
              },
              {
                "input": "dont_overwrite"
              },
              {
                "input": "fix_mgi_id"
              },
              {
                "input": "verbose"
              },
              {
                "input": "disable_adapter_trimming"
              },
              {
                "input": "adapter_sequence"
              },
              {
                "input": "adapter_sequence_r2"
              },
              {
                "input": "adapter_fasta"
              },
              {
                "input": "allow_gap_overlap_trimming"
              },
              {
                "input": "dimer_max_len"
              },
              {
                "input": "trim_front1"
              },
              {
                "input": "trim_tail1"
              },
              {
                "input": "max_len1"
              },
              {
                "input": "trim_front2"
              },
              {
                "input": "trim_tail2"
              },
              {
                "input": "max_len2"
              },
              {
                "input": "dont_eval_duplication"
              },
              {
                "input": "trim_poly_g"
              },
              {
                "input": "poly_g_min_len"
              },
              {
                "input": "disable_trim_poly_g"
              },
              {
                "input": "trim_poly_x"
              },
              {
                "input": "poly_x_min_len"
              },
              {
                "input": "cut_front"
              },
              {
                "input": "cut_tail"
              },
              {
                "input": "cut_right"
              },
              {
                "input": "cut_window_size"
              },
              {
                "input": "cut_mean_quality"
              },
              {
                "input": "cut_front_window_size"
              },
              {
                "input": "cut_front_mean_quality"
              },
              {
                "input": "cut_tail_window_size"
              },
              {
                "input": "cut_tail_mean_quality"
              },
              {
                "input": "cut_right_window_size"
              },
              {
                "input": "cut_right_mean_quality"
              },
              {
                "input": "disable_quality_filtering"
              },
              {
                "input": "qualified_quality_phred"
              },
              {
                "input": "unqualified_percent_limit"
              },
              {
                "input": "n_base_limit"
              },
              {
                "input": "average_qual"
              },
              {
                "input": "disable_length_filtering"
              },
              {
                "input": "length_required"
              },
              {
                "input": "length_limit"
              },
              {
                "input": "low_complexity_filter"
              },
              {
                "input": "complexity_threshold"
              },
              {
                "input": "filter_by_index1"
              },
              {
                "input": "filter_by_index2"
              },
              {
                "input": "filter_by_index_threshold"
              },
              {
                "input": "correction"
              },
              {
                "input": "overlap_len_require"
              },
              {
                "input": "overlap_diff_limit"
              },
              {
                "input": "overlap_diff_percent_limit"
              },
              {
                "input": "umi"
              },
              {
                "input": "umi_loc"
              },
              {
                "input": "umi_len"
              },
              {
                "input": "umi_prefix"
              },
              {
                "input": "umi_skip"
              },
              {
                "input": "umi_delim"
              },
              {
                "input": "json"
              },
              {
                "input": "html"
              },
              {
                "input": "report_title"
              },
              {
                "input": "thread"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "dedup"
              },
              {
                "input": "dup_calc_accuracy"
              },
              {
                "input": "stdout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write retained representatives to stdout. Compare their record count with summary.after_filtering.total_reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "The example's stream_source file supplies the complete FASTQ stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "duplicates.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "dedup"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dup_calc_accuracy"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dedup",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "dedup"
                          }
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "stdout"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With --stdout, passing FASTQ is uncompressed. Ordinary paired reads alternate. Merged records stream when --merged_out is omitted. A named merged file receives them if both destinations are set.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the filter tallies, warnings and progress on stderr. A native configuration or input-file error produces a nonzero exit.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "qc",
            "label": "Per-sample QC reports",
            "doc": "Default fastp.json and fastp.html are created in the working directory. --json and --html override their paths. The JSON summary counts input ends for ordinary paired input. A merged output record represents one pair, and filtering_result.passed_filter_reads can count both contributing ends. For deduplication compare summary.after_filtering.total_reads with the retained FASTQ. Orphan and failed FASTQ files have separate records.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "reads",
            "label": "Read products",
            "doc": "Named FASTQ files, when requested, contain the selected single, paired, merged, orphan, overlap or failed records. Each FASTQ record spans four lines.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          },
          {
            "key": "parts",
            "label": "Numbered FASTQ files",
            "doc": "Inspect all numbered parts together. Rollover at a processing boundary can yield uneven parts even for a fixed number or a line target.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/native-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/options.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/upstream/src/jsonreporter.cpp",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/merge-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/destinations-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/worker-outputs-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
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
      "id": "#batch",
      "class": "CommandLineTool",
      "label": "Process a directory of FASTQs",
      "doc": "Inspect immediate .fq, .fastq, .fq.gz and .fastq.gz files. Names starting with Undetermined and nested directories are skipped. Use simple filenames without whitespace. Different inputs with the same stem can overwrite a clean FASTQ. The helper substitutes the read marker in the filename and looks for its mate in the same directory. Choose distinct sample stems. Start with a fresh report directory so older JSON files do not enter the aggregate.",
      "baseCommand": [
        "taf-fastp",
        "parallel.py"
      ],
      "inputs": [
        {
          "id": "input_dir",
          "label": "Input directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--input_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Discover single-end and paired FASTQ files in this directory.\nValue: One readable directory.\nIf omitted: Uses the process working directory.\nConditions: Uses only the immediate children. Unmatched read 1 files are treated as single-end, and read 2 marker files are skipped.\nExample: Pass --input_dir batch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--input_dir",
            "short": "-i"
          }
        },
        {
          "id": "out_dir",
          "label": "Clean FASTQ directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--out_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write passing reads for every discovered sample.\nValue: A writable directory path, created for the discovered work.\nIf omitted: Only QC reports are written.\nConditions: A clean name uses the uncompressed input stem plus .clean.fastq.gz.\nExample: Pass --out_dir clean.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_dir",
            "short": "-o"
          }
        },
        {
          "id": "report_dir",
          "label": "Per-sample report directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--report_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write per-sample HTML/JSON and overall.html.\nValue: A writable directory path, created for discovered samples.\nIf omitted: Uses out_dir if set, otherwise input_dir.\nConditions: Per-sample report names retain the original FASTQ suffix and substitute the read 1 marker with pe. Check sample JSONs individually.\nExample: Pass --report_dir reports.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report_dir",
            "short": "-r"
          }
        },
        {
          "id": "command",
          "label": "fastp executable",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--command",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the fastp executable inside this release environment.\nValue: A path to an existing fastp executable.\nIf omitted: Uses fastp from the container PATH.\nConditions: A child command is built from this path. Use the packaged path for the version described here.\nExample: Pass --command /usr/local/bin/fastp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--command",
            "short": "-c"
          }
        },
        {
          "id": "args",
          "label": "Additional fastp options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--args",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply one text argument containing options for each child fastp invocation.\nValue: One string of fastp options appropriate to the discovered input layouts.\nIf omitted: The helper supplies the input, report paths and any requested read outputs.\nConditions: Use child options valid for every sample. The helper builds a child shell command. Use simple data and output names.\nExample: Pass --args -w 1 --dont_eval_duplication.",
          "taffish:cli": {
            "origin": "local",
            "long": "--args",
            "short": "-a"
          }
        },
        {
          "id": "parallel",
          "label": "Concurrent child processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--parallel"
          },
          "doc": "Purpose: Set the batch executor's worker count.\nValue: A positive integer number of simultaneous fastp invocations.\nIf omitted: The script computes CPU count divided by four on one options object, then passes its earlier copy's unset value to the Python executor, which selects its own default.\nConditions: An explicit positive value controls concurrent children. The thread count inside each fastp child is a separate setting.\nExample: Pass --parallel 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--parallel",
            "short": "-p"
          }
        },
        {
          "id": "read1_flag",
          "label": "First-mate filename marker",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--read1_flag",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Match this marker to identify mate 1 files.\nValue: A nonempty filename marker.\nIf omitted: Uses R1.\nConditions: Unless the marker already ends in a period, underscore or hyphen, one of those characters must immediately follow it in the filename.\nExample: Pass --read1_flag _A.",
          "taffish:cli": {
            "origin": "local",
            "long": "--read1_flag",
            "short": "-1"
          }
        },
        {
          "id": "read2_flag",
          "label": "Second-mate filename marker",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--read2_flag",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Substitute this marker to locate a matching second mate.\nValue: A nonempty filename marker different from the first.\nIf omitted: Uses R2.\nConditions: An unpaired read 2 marker file is skipped. Mate discovery uses the exact substituted pathname.\nExample: Pass --read2_flag _B.",
          "taffish:cli": {
            "origin": "local",
            "long": "--read2_flag",
            "short": "-2"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The driver prints child commands and elapsed time. Even a failed child can leave a successful driver exit and an overall.html file.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Check each expected sample JSON and FASTQ. The driver captures child stderr internally and does not propagate child exit codes.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "read_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "FASTQ files in the job directory",
          "doc": "Clean, merged, orphan, failed, overlap or numbered files with conventional FASTQ suffixes. Inspect filenames and options to determine their role.",
          "outputBinding": {
            "glob": [
              "*.fq",
              "*/*.fq",
              "*.fastq",
              "*/*.fastq",
              "*.fq.gz",
              "*/*.fq.gz",
              "*.fastq.gz",
              "*/*.fastq.gz"
            ]
          }
        },
        {
          "id": "reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "QC reports in the job directory",
          "doc": "QC reports at the job root or one directory below it. Read the full per-sample JSON to verify counts.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.html",
              "*/*.html",
              "*.htm",
              "*/*.htm"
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
          "doc": "The driver prints child commands and elapsed time. Even a failed child can leave a successful driver exit and an overall.html file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check each expected sample JSON and FASTQ. The driver captures child stderr internally and does not propagate child exit codes."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Names outside these suffixes, deeper or external directories and reports written beside staged inputs require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py"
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
                "input": "input_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "report_dir"
              },
              {
                "input": "command"
              },
              {
                "input": "args"
              },
              {
                "input": "parallel"
              },
              {
                "input": "read1_flag"
              },
              {
                "input": "read2_flag"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-workers",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "parallel"
              },
              "value": 0
            },
            "doc": "For discovered work the Python executor requires a positive explicit worker count.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "parallel"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "reports",
            "label": "Write QC reports for a folder",
            "doc": "Use a fresh report directory and inspect each per-sample JSON.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "report_dir"
              },
              {
                "input": "command"
              },
              {
                "input": "args"
              },
              {
                "input": "parallel"
              },
              {
                "input": "read1_flag"
              },
              {
                "input": "read2_flag"
              }
            ],
            "common": [
              {
                "input": "input_dir"
              },
              {
                "input": "report_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a fresh report directory and inspect each per-sample JSON.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "report_dir"
                    },
                    "value": "reports"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reports",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "report_dir"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out_dir"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "beside-input",
            "label": "Write reports next to the FASTQs",
            "doc": "Use a writable input directory. Open each per-sample JSON there.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "command"
              },
              {
                "input": "args"
              },
              {
                "input": "parallel"
              },
              {
                "input": "read1_flag"
              },
              {
                "input": "read2_flag"
              }
            ],
            "common": [
              {
                "input": "input_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a writable input directory. Open each per-sample JSON there.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "batch"
                    }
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
                      "op": "defined",
                      "ref": {
                        "input": "input_dir"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "report_dir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out_dir"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "beside-input"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "clean",
            "label": "Write clean FASTQs and QC reports",
            "doc": "Select an output directory. Reports default to that directory when no separate report folder is given.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "command"
              },
              {
                "input": "args"
              },
              {
                "input": "parallel"
              },
              {
                "input": "read1_flag"
              },
              {
                "input": "read2_flag"
              },
              {
                "input": "report_dir"
              }
            ],
            "common": [
              {
                "input": "input_dir"
              },
              {
                "input": "out_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select an output directory. Reports default to that directory when no separate report folder is given.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "clean"
                  }
                ]
              },
              {
                "key": "distinct",
                "doc": "Write clean FASTQs and reports to separate directories with one worker.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "args"
                    },
                    "value": "-w 1 --dont_eval_duplication"
                  },
                  {
                    "ref": {
                      "input": "parallel"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "clean"
                  },
                  {
                    "ref": {
                      "input": "report_dir"
                    },
                    "value": "reports"
                  }
                ]
              },
              {
                "key": "markers",
                "doc": "Pair the custom _A and _B files and run the packaged executable.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "args"
                    },
                    "value": "-w 1 --dont_eval_duplication"
                  },
                  {
                    "ref": {
                      "input": "parallel"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "custom"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "clean"
                  },
                  {
                    "ref": {
                      "input": "report_dir"
                    },
                    "value": "reports"
                  },
                  {
                    "ref": {
                      "input": "command"
                    },
                    "value": "/usr/local/bin/fastp"
                  },
                  {
                    "ref": {
                      "input": "read1_flag"
                    },
                    "value": "_A"
                  },
                  {
                    "ref": {
                      "input": "read2_flag"
                    },
                    "value": "_B"
                  }
                ]
              },
              {
                "key": "marker-in-parent",
                "doc": "Discover pairs in group_R1_project. The parent name stays intact while sample_R1.fq is matched to sample_R2.fq.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "args"
                    },
                    "value": "-w 1 --dont_eval_duplication"
                  },
                  {
                    "ref": {
                      "input": "parallel"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "group_R1_project"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "clean"
                  },
                  {
                    "ref": {
                      "input": "report_dir"
                    },
                    "value": "reports"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-clean",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
                  "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "qc",
              "reads"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The driver prints child commands and elapsed time. Even a failed child can leave a successful driver exit and an overall.html file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check each expected sample JSON and FASTQ. The driver captures child stderr internally and does not propagate child exit codes.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "qc",
            "label": "Per-sample and overall reports",
            "doc": "One .json and .html per successful sample plus overall.html. Empty or incomplete summaries can accompany a zero exit. Check the expected sample names and summary fields.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "reads",
            "label": "Clean FASTQs",
            "doc": "The named output directory contains a .clean.fastq.gz for each passing read file, when requested.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out_dir"
              }
            }
          },
          {
            "key": "beside-input",
            "label": "Reports beside inputs",
            "doc": "Without an output or report directory the helper writes beside the input FASTQs. Those writes require a writable input directory and may be outside CWL output collection.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/source/image/parallel.py",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/intake-01/parallel-short-help/stdout",
              "../../../../../../logs/bio/tools/fastp/1.4.0-r1/rev-1/native-audit-01/result.json"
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
