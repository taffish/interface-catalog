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
  "taffish:entryBasis": "The source-only packaging tag, two matching isolated launcher builds, package Dockerfile and the fixed linux/arm64 image identify the managed program, original upstream CLI, resource helper and packaging probes. Only the package's own entry points are included.",
  "taffish:app": {
    "repository": "https://github.com/taffish/compleasm",
    "name": "compleasm",
    "version": "0.2.10-r1",
    "command": "taf-compleasm"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Compleasm task",
      "doc": "Read the tagged packaging help and choose the managed CLI, the original CLI or a resource helper.",
      "baseCommand": [
        "taf-compleasm",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the tagged packaging help and choose the managed CLI, the original CLI or a resource helper.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Read the tagged packaging help and choose the managed CLI, the original CLI or a resource helper."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the wrapper diagnostic stream for package configuration errors."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#managed",
            "#upstream",
            "#database",
            "#package-smoke",
            "#package-version",
            "#package-compile"
          ]
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": []
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Choose a Compleasm task",
            "doc": "Read the tagged packaging help and choose the managed CLI, the original CLI or a resource helper.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the tagged packaging help and choose the managed CLI, the original CLI or a resource helper.",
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
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/host-01/host-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the tagged packaging help and choose the managed CLI, the original CLI or a resource helper.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the wrapper diagnostic stream for package configuration errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      }
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Read the packaging version",
      "doc": "Print the package identity and version 0.2.10-r1. The native CLI separately reports 0.2.10.",
      "baseCommand": [
        "taf-compleasm",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the package identity and version 0.2.10-r1. The native CLI separately reports 0.2.10.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Print the package identity and version 0.2.10-r1. The native CLI separately reports 0.2.10."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the wrapper diagnostic stream for package configuration errors."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
            "inputs": []
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Read the packaging version",
            "doc": "Print the package identity and version 0.2.10-r1. The native CLI separately reports 0.2.10.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the package identity and version 0.2.10-r1. The native CLI separately reports 0.2.10.",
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
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/host-01/host-version",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the package identity and version 0.2.10-r1. The native CLI separately reports 0.2.10.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the wrapper diagnostic stream for package configuration errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      }
    },
    {
      "id": "#package-compile",
      "class": "CommandLineTool",
      "label": "Preview the default backend invocation",
      "doc": "Print generated shell for the package's default command without running an analysis.",
      "baseCommand": [
        "taf-compleasm",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print generated shell for the package's default command without running an analysis.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Print generated shell for the package's default command without running an analysis."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the wrapper diagnostic stream for package configuration errors."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
            "inputs": []
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Preview the default backend invocation",
            "doc": "Print generated shell for the package's default command without running an analysis.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print generated shell for the package's default command without running an analysis.",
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
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/host-01/host-compile",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print generated shell for the package's default command without running an analysis.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the wrapper diagnostic stream for package configuration errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      }
    },
    {
      "id": "#managed",
      "class": "CommandLineTool",
      "label": "Choose a subcommand",
      "doc": "For analysis set TAFFISH_COMPLEASM_DB_PATH to a prepared physical host directory and use -L /compleasm-db. The wrapper mounts it read-only. The adapter verifies its files and rejects missing members. Explicit remote lists and downloads use upstream behavior. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#managed-version",
            "#managed-download",
            "#managed-list",
            "#managed-protein",
            "#managed-miniprot",
            "#managed-analyze",
            "#managed-run"
          ]
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Choose a native subcommand",
            "doc": "Display the six native subcommands. Choose run for an assembly, analyze for an existing alignment, protein for a proteome, miniprot to align, or download/list for resource management.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the six native subcommands. Choose run for an assembly, analyze for an existing alignment, protein for a proteome, miniprot to align, or download/list for resource management.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      }
    },
    {
      "id": "#managed-version",
      "class": "CommandLineTool",
      "label": "Read the native version",
      "doc": "Display the executable name and software version 0.2.10 on stdout. Both -v and --version select the version action.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the executable name and version on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Read the executable name and version on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The version query needs no inputs."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
            "inputs": []
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Read the native version",
            "doc": "Display the executable name and software version 0.2.10 on stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the executable name and software version 0.2.10 on stdout.",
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
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-version",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the executable name and version on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The version query needs no inputs.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      }
    },
    {
      "id": "#managed-download",
      "class": "CommandLineTool",
      "label": "Obtain lineage caches",
      "doc": "For analysis set TAFFISH_COMPLEASM_DB_PATH to a prepared physical host directory and use -L /compleasm-db. The wrapper mounts it read-only. The adapter verifies its files and rejects missing members. Explicit remote lists and downloads use upstream behavior. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "download"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "lineages",
          "label": "Lineages to obtain",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 150,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Select the upstream lineage names for the mutable download cache.\nValue: One or more lineage names as separate arguments, in order. Each argument may also contain comma-separated names.\nIf omitted: The native parser requires at least one name.\nConditions: Use a writable cache and the matching --odb edition. This command can refresh metadata and fetch eukaryota and placement resources too.\nExample: Use [\"toy\", \"eukaryota\"] with the prepared offline replay cache."
        },
        {
          "id": "library_path",
          "label": "Stage a library directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use an existing directory staged for the job. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the current working directory.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use library as a staged Directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Use a backend-visible library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use a backend-visible path string, such as a mounted directory or writable relative cache name. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the current working directory.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use /compleasm-db for a verified mounted root, or manual-library for a job-local cache.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "OrthoDB edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset edition used to resolve names or filter local completion markers.\nValue: One edition string matching the local data, for example odb10, odb12 or odb12.2.\nIf omitted: Use odb12. The bundled resource examples explicitly select odb12.2.\nConditions: The general CLI accepts text. The managed installer verifies full IDs against a fixed catalog; an edition alone does not install data.\nExample: Use odb12.2 for toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "lineages"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-lineages",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "lineages"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "lineages"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "This operation requires lineages when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "single-library-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one input representation for the native library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "lineages"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-download-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "cache",
            "label": "Populate or reuse an upstream cache",
            "doc": "Provide one or more lineage names. The example reads an existing cache with its markers and catalog. To retain new downloads, use a persistent backend-visible writable cache. Upstream also initializes eukaryota and placement resources. The offline example uses existing completion markers and a cached catalog; no fresh online transfer was tested.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "lineages"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "lineages"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one or more lineage names. The example reads an existing cache with its markers and catalog. To retain new downloads, use a persistent backend-visible writable cache. Upstream also initializes eukaryota and placement resources. The offline example uses existing completion markers and a cached catalog; no fresh online transfer was tested.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "lineages"
                    },
                    "value": [
                      "toy",
                      "eukaryota"
                    ]
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              },
              {
                "key": "comma",
                "doc": "The native parser also splits a single comma-separated argument into the same two lineage names.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "lineages"
                    },
                    "value": [
                      "toy,eukaryota"
                    ]
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cache",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineages"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "lineages"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-download-cache",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "cache",
            "label": "Mutable upstream cache",
            "doc": "The upstream downloader may write the catalog, marker files, placement files and lineage directories in -L. Existing markers can skip retrieval.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#managed-list",
      "class": "CommandLineTool",
      "label": "List available lineages",
      "doc": "For analysis set TAFFISH_COMPLEASM_DB_PATH to a prepared physical host directory and use -L /compleasm-db. The wrapper mounts it read-only. The adapter verifies its files and rejects missing members. Explicit remote lists and downloads use upstream behavior. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "list"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "remote",
          "label": "List remote catalog names",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--remote"
          },
          "doc": "Purpose: List the lineage keys in upstream's resource catalog.\nValue: A switch without an argument.\nIf omitted: The remote catalog is not listed.\nConditions: Can be combined with --local. Remote lookup checks the catalog hash online; a cached file_versions.tsv can be used when it is unreachable.\nExample: Enable --remote with a job-local writable cache.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remote"
          }
        },
        {
          "id": "local",
          "label": "List local lineage markers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--local"
          },
          "doc": "Purpose: Print names whose completion-marker suffix matches the selected edition.\nValue: A switch without an argument.\nIf omitted: The local names are not listed.\nConditions: An explicit readable -L directory is required. This action accepts a marker alone and does not verify that the actual library is complete.\nExample: Enable --local.",
          "taffish:cli": {
            "origin": "local",
            "long": "--local"
          }
        },
        {
          "id": "odb",
          "label": "OrthoDB edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset edition used to resolve names or filter local completion markers.\nValue: One edition string matching the local data, for example odb10, odb12 or odb12.2.\nIf omitted: Use odb12. The bundled resource examples explicitly select odb12.2.\nConditions: The general CLI accepts text. The managed installer verifies full IDs against a fixed catalog; an edition alone does not install data.\nExample: Use odb12.2 for toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "library_path",
          "label": "Stage a library directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 15,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use an existing directory staged for the job. Accepted spellings include -L, --library_path.\nIf omitted: Local listing requires an explicit directory. Remote-only listing defaults to mb_downloads.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use library as a staged Directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Use a backend-visible library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 16,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use a backend-visible path string, such as a mounted directory or writable relative cache name. Accepted spellings include -L, --library_path.\nIf omitted: Local listing requires an explicit directory. Remote-only listing defaults to mb_downloads.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use /compleasm-db for a verified mounted root, or manual-library for a job-local cache.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "remote"
              },
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "single-library-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one input representation for the native library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "list-mode",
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
                        "input": "remote"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "remote"
                      },
                      "value": true
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "local"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "local"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Select local, remote or both.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "local-library",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "library_path"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "library_location"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "library_location"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "doc": "Local listing requires an explicit library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "local"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "local"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "remote"
              },
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-list-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "local",
            "label": "List locally marked lineages",
            "doc": "Read a visible directory. Only file names ending in the chosen edition's .done suffix are listed, in the order supplied by the filesystem. Use compleasm-db verification separately for an installed managed root.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "remote"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a visible directory. Only file names ending in the chosen edition's .done suffix are listed, in the order supplied by the filesystem. Use compleasm-db verification separately for an installed managed root.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "library"
                    }
                  }
                ]
              },
              {
                "key": "mounted",
                "doc": "With TAFFISH_COMPLEASM_DB_PATH set to a verified host directory, list markers on its read-only container mount.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/compleasm-db"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-local",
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
                            "input": "local"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "local"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "library_path"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "library_location"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "library_location"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "remote"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "remote"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-list-local",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "remote",
            "label": "Inspect the upstream catalog",
            "doc": "The upstream implementation checks its remote hash and falls back to the local file_versions.tsv if contact fails. It prints catalog lineage keys across editions; --odb alone does not filter this remote table.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "remote"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "remote"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The upstream implementation checks its remote hash and falls back to the local file_versions.tsv if contact fails. It prints catalog lineage keys across editions; --odb alone does not filter this remote table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "remote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-remote",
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
                            "input": "remote"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "remote"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "local"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "local"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-list-remote",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "both",
            "label": "List local markers and catalog entries",
            "doc": "The local section comes first, followed by the remote catalog section. Supply a directory readable for local markers and writable for normal upstream refresh.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "local"
              },
              {
                "input": "remote"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "local"
              },
              {
                "input": "remote"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The local section comes first, followed by the remote catalog section. Supply a directory readable for local markers and writable for normal upstream refresh.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "remote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-both",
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
                            "input": "local"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "local"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "remote"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "remote"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "library_path"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "library_location"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "library_location"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-list-both",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#managed-protein",
      "class": "CommandLineTool",
      "label": "Assess protein completeness",
      "doc": "For analysis set TAFFISH_COMPLEASM_DB_PATH to a prepared physical host directory and use -L /compleasm-db. The wrapper mounts it read-only. The adapter verifies its files and rejects missing members. Explicit remote lists and downloads use upstream behavior. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "protein"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "proteins",
          "label": "Sample proteins",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-p",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assess completeness of the sample's predicted protein set against lineage marker profiles.\nValue: One protein FASTA. Record identifiers distinguish different matches. Accepted spellings include -p, --proteins.\nIf omitted: Protein assessment requires this file.\nConditions: Use the protein entry for an existing proteome. Select run to assess an assembly.\nExample: Use proteins.faa; paired.faa in the additional example contains two named copies.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--proteins"
          }
        },
        {
          "id": "lineage",
          "label": "Marker lineage",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the group whose single-copy orthologs will be evaluated.\nValue: One lineage name. Native code takes the portion before the first underscore and appends the selected OrthoDB edition. Accepted spellings include -l, --lineage.\nIf omitted: The native parser requires a lineage for this task.\nConditions: With --autolineage the assembly workflow starts from eukaryota. For manual selection use a library containing the requested member.\nExample: Use toy with --odb odb12.2 and the matching test library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--lineage"
          }
        },
        {
          "id": "outdir",
          "label": "Results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this task's alignment or completeness files under the chosen directory.\nValue: One output directory name. A relative name is created below the job working directory. Accepted spellings include -o, --outdir.\nIf omitted: Analysis or alignment requires an output destination.\nConditions: Use a fresh writable directory with an existing parent and a path without whitespace. Completion markers can reuse prior files; protein summaries append another block on repeat.\nExample: Use results as the output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--outdir"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers.\nValue: An integer count. Use 1 or more for an analysis. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Some component processes still use one CPU per marker. Allocate workers within the available CPUs.\nExample: Use 1 for the small fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "library_path",
          "label": "Stage a library directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: For analysis, the managed adapter verifies every recorded member before using a prepared library. Database auto-mount can expose a configured root at /compleasm-db; select it explicitly with -L.\nValue: Use an existing directory staged for the job. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the working directory. It must already contain a verified library.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. The prepared root must be a physical directory. The package rejects a CWL staging symlink. Set TAFFISH_COMPLEASM_DB_PATH to the prepared host root and pass /compleasm-db for a read-only mount.\nExample: Use library as a staged Directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Use a backend-visible library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 19,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: For analysis, the managed adapter verifies every recorded member before using a prepared library. Database auto-mount can expose a configured root at /compleasm-db; select it explicitly with -L.\nValue: Use a backend-visible path string, such as a mounted directory or writable relative cache name. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the working directory. It must already contain a verified library.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. The prepared root must be a physical directory. The package rejects a CWL staging symlink. Set TAFFISH_COMPLEASM_DB_PATH to the prepared host root and pass /compleasm-db for a read-only mount.\nExample: Use /compleasm-db for a verified mounted root, or manual-library for a job-local cache.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "OrthoDB edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset edition used to resolve names or filter local completion markers.\nValue: One edition string matching the local data, for example odb10, odb12 or odb12.2.\nIf omitted: Use odb12. The bundled resource examples explicitly select odb12.2.\nConditions: The general CLI accepts text. The managed installer verifies full IDs against a fixed catalog; an edition alone does not install data.\nExample: Use odb12.2 for toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "hmmsearch_execute_path",
          "label": "Executable path for hmmsearch",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--hmmsearch_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the hmmsearch executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: The executable must be accessible inside the release backend. Paths with whitespace can be split by upstream.\nExample: Use /opt/conda/bin/hmmsearch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmsearch_execute_path"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "Read full_table.tsv in the output root for per-marker protein hits. A duplicated marker may occupy multiple rows but contributes once to D and N in summary.txt. N counts distinct marker groups represented by the HMM output and the lineage score cutoffs. In the two-copy fixture D is one marker and full_table.tsv lists two protein IDs. Reusing an output directory can append another summary block.",
          "outputBinding": {
            "glob": [
              "*/summary.txt",
              "*/full_table.tsv",
              "*/protein_hmmsearch.done"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL gathers the listed primary names for a job-relative output directory one level below the work directory. Additional intermediates, nested custom destinations and absolute paths require separate retrieval. Diagnostics remain in stderr."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "proteins"
              },
              {
                "input": "lineage"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-proteins",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "proteins"
              }
            },
            "doc": "This operation requires proteins when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-lineage",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "lineage"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "lineage"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires lineage when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-outdir",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "outdir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "outdir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires outdir when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "single-library-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one input representation for the native library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "workers-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Protein marker searches need a positive worker count.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "threads"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "proteins"
              },
              {
                "input": "lineage"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-protein-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "proteome",
            "label": "Assess a predicted protein set",
            "doc": "Provide protein FASTA and a matching marker library. Read results/summary.txt for S/D/F/M and N, and results/full_table.tsv for the protein identifiers assigned to each marker. N counts marker groups.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "proteins"
              },
              {
                "input": "lineage"
              },
              {
                "input": "outdir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "hmmsearch_execute_path"
              }
            ],
            "common": [
              {
                "input": "proteins"
              },
              {
                "input": "lineage"
              },
              {
                "input": "outdir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide protein FASTA and a matching marker library. Read results/summary.txt for S/D/F/M and N, and results/full_table.tsv for the protein identifiers assigned to each marker. N counts marker groups.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/compleasm-db"
                  }
                ]
              },
              {
                "key": "copies",
                "doc": "Two differently named matching proteins give D:100.00%, 1 and two Duplicated rows for marker 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/compleasm-db"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "hmmsearch_execute_path"
                    },
                    "value": "/opt/conda/bin/hmmsearch"
                  }
                ]
              },
              {
                "key": "missing",
                "doc": "The short control has no accepted marker hit. Read the single Missing row and M:100.00%, 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "no-hit.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/compleasm-db"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-proteome",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "proteins"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "outdir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "outdir"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-protein",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Find the outputs",
            "doc": "Read full_table.tsv in the output root for per-marker protein hits. A duplicated marker may occupy multiple rows but contributes once to D and N in summary.txt. N counts distinct marker groups represented by the HMM output and the lineage score cutoffs. In the two-copy fixture D is one marker and full_table.tsv lists two protein IDs. Reusing an output directory can append another summary block.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#managed-miniprot",
      "class": "CommandLineTool",
      "label": "Align lineage proteins",
      "doc": "For analysis set TAFFISH_COMPLEASM_DB_PATH to a prepared physical host directory and use -L /compleasm-db. The wrapper mounts it read-only. The adapter verifies its files and rejects missing members. Explicit remote lists and downloads use upstream behavior. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "miniprot"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "assembly",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the assembled nucleotide contigs to align to reference proteins.\nValue: One readable nucleotide FASTA file. Contig identifiers are used in the alignment table. Accepted spellings include -a, --assembly.\nIf omitted: This analysis needs an assembly; help can run without it.\nConditions: Use paths without whitespace in the backend. A contig restriction later refers to the FASTA identifiers.\nExample: Use genome.fa containing the sample assembly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--assembly"
          }
        },
        {
          "id": "protein",
          "label": "Reference proteins",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-p",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Align these protein sequences to the supplied assembly.\nValue: One protein FASTA. For subsequent Compleasm analysis use the lineage reference proteins with their original identifiers. Accepted spellings include -p, --protein.\nIf omitted: The alignment needs both protein and assembly FASTA.\nConditions: A generic protein FASTA can produce alignments but unrelated names do not identify lineage markers for analyze.\nExample: Use reference.faa from the chosen lineage.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--protein"
          }
        },
        {
          "id": "outdir",
          "label": "Results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this task's alignment or completeness files under the chosen directory.\nValue: One output directory name. A relative name is created below the job working directory. Accepted spellings include -o, --outdir.\nIf omitted: Analysis or alignment requires an output destination.\nConditions: Use a fresh writable directory with an existing parent and a path without whitespace. Completion markers can reuse prior files; protein summaries append another block on repeat.\nExample: Use results as the output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--outdir"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers.\nValue: An integer count. Use 1 or more for an analysis. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Some component processes still use one CPU per marker. Allocate workers within the available CPUs.\nExample: Use 1 for the small fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "outs",
          "label": "Relative alignment-score cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--outs"
          },
          "doc": "Purpose: Pass the minimum fraction of the best alignment score to miniprot.\nValue: A real-valued score ratio, normally from zero to one.\nIf omitted: The parser passes 0.95. The run help also displays a conflicting bracketed 0.99.\nConditions: This affects the alignment stage. Existing alignment completion markers can skip that stage.\nExample: Use 0.8 to retain alignments scoring at least 80% of the best score.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outs"
          }
        },
        {
          "id": "miniprot_execute_path",
          "label": "Executable path for miniprot",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--miniprot_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the miniprot executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: The executable must be accessible inside the release backend. Paths with whitespace can be split by upstream.\nExample: Use /opt/conda/bin/miniprot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--miniprot_execute_path"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "Read miniprot_output.gff in the named directory and look for miniprot.done. The completion marker alone does not establish that the GFF is present or valid.",
          "outputBinding": {
            "glob": [
              "*/miniprot_output.gff",
              "*/miniprot.done"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL gathers the listed primary names for a job-relative output directory one level below the work directory. Additional intermediates, nested custom destinations and absolute paths require separate retrieval. Diagnostics remain in stderr."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-assembly",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "assembly"
              }
            },
            "doc": "This operation requires assembly when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-protein",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "protein"
              }
            },
            "doc": "This operation requires protein when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-outdir",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "outdir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "outdir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires outdir when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-miniprot-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "align",
            "label": "Align reference proteins to an assembly",
            "doc": "Give an assembly and the matching protein FASTA. Read results/miniprot_output.gff and its completion marker. A pre-existing miniprot.done can skip work even when the alignment is missing.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              }
            ],
            "common": [
              {
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give an assembly and the matching protein FASTA. Read results/miniprot_output.gff and its completion marker. A pre-existing miniprot.done can skip work even when the alignment is missing.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  }
                ]
              },
              {
                "key": "options",
                "doc": "Select one worker and an explicit score ratio and executable.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "outs"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "miniprot_execute_path"
                    },
                    "value": "/opt/conda/bin/miniprot"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-align",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assembly"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "protein"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "outdir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "outdir"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-align",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Find the outputs",
            "doc": "Read miniprot_output.gff in the named directory and look for miniprot.done. The completion marker alone does not establish that the GFF is present or valid.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#managed-analyze",
      "class": "CommandLineTool",
      "label": "Classify an existing alignment",
      "doc": "For analysis set TAFFISH_COMPLEASM_DB_PATH to a prepared physical host directory and use -L /compleasm-db. The wrapper mounts it read-only. The adapter verifies its files and rejects missing members. Explicit remote lists and downloads use upstream behavior. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "analyze"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "gff",
          "label": "Miniprot alignment with translations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Classify an existing alignment against the selected lineage.\nValue: One Compleasm-compatible miniprot GFF containing its PAF/translation records and original marker identifiers. Accepted spellings include -g, --gff.\nIf omitted: Analyzing existing alignments requires this file.\nConditions: A generic feature-only GFF lacks the records used here. Match its reference proteins to the lineage library.\nExample: Use alignment.gff made from genome.fa and the lineage reference proteins.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g",
            "long": "--gff"
          }
        },
        {
          "id": "lineage",
          "label": "Marker lineage",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the group whose single-copy orthologs will be evaluated.\nValue: One lineage name. Native code takes the portion before the first underscore and appends the selected OrthoDB edition. Accepted spellings include -l, --lineage.\nIf omitted: The native parser requires a lineage for this task.\nConditions: With --autolineage the assembly workflow starts from eukaryota. For manual selection use a library containing the requested member.\nExample: Use toy with --odb odb12.2 and the matching test library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--lineage"
          }
        },
        {
          "id": "output_dir",
          "label": "Results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this task's alignment or completeness files under the chosen directory.\nValue: One output directory name. A relative name is created below the job working directory. Accepted spellings include -o, --output_dir.\nIf omitted: Analysis or alignment requires an output destination.\nConditions: Use a fresh writable directory with an existing parent and a path without whitespace. Completion markers can reuse prior files; protein summaries append another block on repeat.\nExample: Use results as the output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output_dir"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers.\nValue: An integer count. Use 1 or more for an analysis. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Some component processes still use one CPU per marker. Allocate workers within the available CPUs.\nExample: Use 1 for the small fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "library_path",
          "label": "Stage a library directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: For analysis, the managed adapter verifies every recorded member before using a prepared library. Database auto-mount can expose a configured root at /compleasm-db; select it explicitly with -L.\nValue: Use an existing directory staged for the job. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the working directory. It must already contain a verified library.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. The prepared root must be a physical directory. The package rejects a CWL staging symlink. Set TAFFISH_COMPLEASM_DB_PATH to the prepared host root and pass /compleasm-db for a read-only mount.\nExample: Use library as a staged Directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Use a backend-visible library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 19,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: For analysis, the managed adapter verifies every recorded member before using a prepared library. Database auto-mount can expose a configured root at /compleasm-db; select it explicitly with -L.\nValue: Use a backend-visible path string, such as a mounted directory or writable relative cache name. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the working directory. It must already contain a verified library.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. The prepared root must be a physical directory. The package rejects a CWL staging symlink. Set TAFFISH_COMPLEASM_DB_PATH to the prepared host root and pass /compleasm-db for a read-only mount.\nExample: Use /compleasm-db for a verified mounted root, or manual-library for a job-local cache.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "OrthoDB edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset edition used to resolve names or filter local completion markers.\nValue: One edition string matching the local data, for example odb10, odb12 or odb12.2.\nIf omitted: Use odb12. The bundled resource examples explicitly select odb12.2.\nConditions: The general CLI accepts text. The managed installer verifies full IDs against a fixed catalog; an edition alone does not install data.\nExample: Use odb12.2 for toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "hmmsearch_execute_path",
          "label": "Executable path for hmmsearch",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--hmmsearch_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the hmmsearch executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: The executable must be accessible inside the release backend. Paths with whitespace can be split by upstream.\nExample: Use /opt/conda/bin/hmmsearch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmsearch_execute_path"
          }
        },
        {
          "id": "specified_contigs",
          "label": "Contigs to include",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--specified_contigs",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Restrict the classification to named assembly contigs.\nValue: One or more exact contig identifiers as separate arguments after the flag.\nIf omitted: Evaluate all contigs in the alignment.\nConditions: When reliable hits exist the program reports an error if none of the requested names occurs. This form preserves item order.\nExample: Use [\"chr1\", \"unused\"] to include chr1 when the second name is absent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--specified_contigs"
          }
        },
        {
          "id": "retrocopy",
          "label": "Report retrocopies separately",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--retrocopy"
          },
          "doc": "Purpose: Give qualifying intronless copies their own R category in assembly-mode summaries.\nValue: A switch without an argument.\nIf omitted: Count retrocopies with duplicated markers and omit the R row.\nConditions: Requires the genome/alignment classification branch. The protein-only table has different categories.\nExample: Enable --retrocopy to report R even when its count is zero.",
          "taffish:cli": {
            "origin": "local",
            "long": "--retrocopy"
          }
        },
        {
          "id": "min_diff",
          "label": "Separation of the two best candidates",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--min_diff"
          },
          "doc": "Purpose: Set the relative difference in the combined identity-and-length score needed to choose the top candidate alone.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.2.\nConditions: Small differences keep both groups for comparison.\nExample: Use 0.1 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_diff"
          }
        },
        {
          "id": "min_identity",
          "label": "Compatibility identity threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--min_identity"
          },
          "doc": "Purpose: Accept the identity option present in this release's CLI.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.4.\nConditions: The active length-based classification passes zero to its internal evaluator; setting this option does not apply the advertised identity filter.\nExample: Use 0.99 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_identity"
          }
        },
        {
          "id": "min_length_percent",
          "label": "Compatibility mapped-length fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--min_length_percent"
          },
          "doc": "Purpose: Accept the mapped-length fraction exposed by this release's parser.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.6.\nConditions: The parser stores the value; the active classification path does not apply it as an additional length filter.\nExample: Use 0.99 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length_percent"
          }
        },
        {
          "id": "min_complete",
          "label": "Deprecated completeness threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--min_complete"
          },
          "doc": "Purpose: Read an older invocation that still supplies a completeness threshold.\nValue: A real number expressed as a fraction.\nIf omitted: Leave the compatibility option unset; no warning is emitted.\nConditions: An explicit value emits a warning on stderr and is ignored. Length cutoffs from the lineage control classification.\nExample: Use 0.9 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_complete"
          }
        },
        {
          "id": "min_rise",
          "label": "Relative length advantage",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--min_rise"
          },
          "doc": "Purpose: Set the extra relative length needed for a competing classification to take precedence.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.5.\nConditions: Used during competing candidate classification; it is not a general minimum gene length.\nExample: Use 0.7 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_rise"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "Read summary.txt in the output root, and the native and BUSCO-style full tables, detected gene GFF and marker proteins in its lineage subdirectory. Dataset metadata in the header can differ from the observed denominator N. N counts distinct marker IDs present in the parsed alignment and the lineage score cutoffs. The header reads the dataset metadata. In one controlled run the header named 9 BUSCOs and the computed N was 1. The summary categories are single-copy, duplicated, fragmented, interspaced and missing, with retrocopy reported when requested.",
          "outputBinding": {
            "glob": [
              "*/summary.txt",
              "*/*/full_table.tsv",
              "*/*/full_table_busco_format.tsv",
              "*/*/detected_genes.gff",
              "*/*/gene_marker.fasta",
              "*/*/translated_protein.fasta"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL gathers the listed primary names for a job-relative output directory one level below the work directory. Additional intermediates, nested custom destinations and absolute paths require separate retrieval. Diagnostics remain in stderr."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-gff",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "gff"
              }
            },
            "doc": "This operation requires gff when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-lineage",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "lineage"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "lineage"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires lineage when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-output-dir",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "output_dir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "output_dir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires output_dir when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "single-library-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one input representation for the native library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "contigs-nonempty",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "specified_contigs"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "The contig option takes at least one name.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-analyze-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "score",
            "label": "Score an existing alignment",
            "doc": "Supply a miniprot alignment with translations and matching marker IDs. Read the summary in the output root and the two marker tables in the lineage subdirectory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a miniprot alignment with translations and matching marker IDs. Read the summary in the output root and the two marker tables in the lineage subdirectory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/compleasm-db"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-score",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gff"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "specified_contigs"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "specified_contigs"
                            },
                            "min": 1
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-analyze",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "contigs",
            "label": "Score selected contigs",
            "doc": "Select one or more contig IDs from that alignment. With reliable hits but no matching contig the command fails. The example keeps chr1 and separately displays the R category.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "threads"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "help"
              },
              {
                "input": "library_path"
              }
            ],
            "common": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "threads"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              },
              {
                "input": "hmmsearch_execute_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select one or more contig IDs from that alignment. With reliable hits but no matching contig the command fails. The example keeps chr1 and separately displays the R category.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/compleasm-db"
                  },
                  {
                    "ref": {
                      "input": "specified_contigs"
                    },
                    "value": [
                      "chr1",
                      "unused"
                    ]
                  },
                  {
                    "ref": {
                      "input": "retrocopy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_diff"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "min_identity"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_length_percent"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_complete"
                    },
                    "value": 0.9
                  },
                  {
                    "ref": {
                      "input": "min_rise"
                    },
                    "value": 0.7
                  },
                  {
                    "ref": {
                      "input": "hmmsearch_execute_path"
                    },
                    "value": "/opt/conda/bin/hmmsearch"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-contigs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gff"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "specified_contigs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "specified_contigs"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-analyze-contigs",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Find the outputs",
            "doc": "Read summary.txt in the output root, and the native and BUSCO-style full tables, detected gene GFF and marker proteins in its lineage subdirectory. Dataset metadata in the header can differ from the observed denominator N. N counts distinct marker IDs present in the parsed alignment and the lineage score cutoffs. The header reads the dataset metadata. In one controlled run the header named 9 BUSCOs and the computed N was 1. The summary categories are single-copy, duplicated, fragmented, interspaced and missing, with retrocopy reported when requested.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#managed-run",
      "class": "CommandLineTool",
      "label": "Assess genome completeness",
      "doc": "For analysis set TAFFISH_COMPLEASM_DB_PATH to a prepared physical host directory and use -L /compleasm-db. The wrapper mounts it read-only. The adapter verifies its files and rejects missing members. Explicit remote lists and downloads use upstream behavior. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "run"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "assembly_path",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the assembled nucleotide contigs to align to reference proteins.\nValue: One readable nucleotide FASTA file. Contig identifiers are used in the alignment table. Accepted spellings include -a, --assembly_path.\nIf omitted: This analysis needs an assembly; help can run without it.\nConditions: Use paths without whitespace in the backend. A contig restriction later refers to the FASTA identifiers.\nExample: Use genome.fa containing the sample assembly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--assembly_path"
          }
        },
        {
          "id": "output_dir",
          "label": "Results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this task's alignment or completeness files under the chosen directory.\nValue: One output directory name. A relative name is created below the job working directory. Accepted spellings include -o, --output_dir.\nIf omitted: Analysis or alignment requires an output destination.\nConditions: Use a fresh writable directory with an existing parent and a path without whitespace. Completion markers can reuse prior files; protein summaries append another block on repeat.\nExample: Use results as the output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output_dir"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers.\nValue: An integer count. Use 1 or more for an analysis. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Some component processes still use one CPU per marker. Allocate workers within the available CPUs.\nExample: Use 1 for the small fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "lineage",
          "label": "Marker lineage",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the group whose single-copy orthologs will be evaluated.\nValue: One lineage name. Native code takes the portion before the first underscore and appends the selected OrthoDB edition. Accepted spellings include -l, --lineage.\nIf omitted: Choose --autolineage to infer a lineage. With neither selection the command exits with a usage error.\nConditions: With --autolineage the assembly workflow starts from eukaryota. For manual selection use a library containing the requested member.\nExample: Use toy with --odb odb12.2 and the matching test library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--lineage"
          }
        },
        {
          "id": "library_path",
          "label": "Stage a library directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: For analysis, the managed adapter verifies every recorded member before using a prepared library. Database auto-mount can expose a configured root at /compleasm-db; select it explicitly with -L.\nValue: Use an existing directory staged for the job. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the working directory. It must already contain a verified library.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. The prepared root must be a physical directory. The package rejects a CWL staging symlink. Set TAFFISH_COMPLEASM_DB_PATH to the prepared host root and pass /compleasm-db for a read-only mount.\nExample: Use library as a staged Directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Use a backend-visible library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 19,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: For analysis, the managed adapter verifies every recorded member before using a prepared library. Database auto-mount can expose a configured root at /compleasm-db; select it explicitly with -L.\nValue: Use a backend-visible path string, such as a mounted directory or writable relative cache name. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the working directory. It must already contain a verified library.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. The prepared root must be a physical directory. The package rejects a CWL staging symlink. Set TAFFISH_COMPLEASM_DB_PATH to the prepared host root and pass /compleasm-db for a read-only mount.\nExample: Use /compleasm-db for a verified mounted root, or manual-library for a job-local cache.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "OrthoDB edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset edition used to resolve names or filter local completion markers.\nValue: One edition string matching the local data, for example odb10, odb12 or odb12.2.\nIf omitted: Use odb12. The bundled resource examples explicitly select odb12.2.\nConditions: The general CLI accepts text. The managed installer verifies full IDs against a fixed catalog; an edition alone does not install data.\nExample: Use odb12.2 for toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "specified_contigs",
          "label": "Contigs to include",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--specified_contigs",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Restrict the classification to named assembly contigs.\nValue: One or more exact contig identifiers as separate arguments after the flag.\nIf omitted: Evaluate all contigs in the alignment.\nConditions: When reliable hits exist the program reports an error if none of the requested names occurs. This form preserves item order.\nExample: Use [\"chr1\", \"unused\"] to include chr1 when the second name is absent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--specified_contigs"
          }
        },
        {
          "id": "outs",
          "label": "Relative alignment-score cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--outs"
          },
          "doc": "Purpose: Pass the minimum fraction of the best alignment score to miniprot.\nValue: A real-valued score ratio, normally from zero to one.\nIf omitted: The parser passes 0.95. The run help also displays a conflicting bracketed 0.99.\nConditions: This affects the alignment stage. Existing alignment completion markers can skip that stage.\nExample: Use 0.8 to retain alignments scoring at least 80% of the best score.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outs"
          }
        },
        {
          "id": "miniprot_execute_path",
          "label": "Executable path for miniprot",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--miniprot_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the miniprot executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: The executable must be accessible inside the release backend. Paths with whitespace can be split by upstream.\nExample: Use /opt/conda/bin/miniprot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--miniprot_execute_path"
          }
        },
        {
          "id": "hmmsearch_execute_path",
          "label": "Executable path for hmmsearch",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--hmmsearch_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the hmmsearch executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: The executable must be accessible inside the release backend. Paths with whitespace can be split by upstream.\nExample: Use /opt/conda/bin/hmmsearch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmsearch_execute_path"
          }
        },
        {
          "id": "autolineage",
          "label": "Infer the lineage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--autolineage"
          },
          "doc": "Purpose: Start from eukaryota, place its marker proteins with SEPP and select the matching lineage.\nValue: A switch without an argument.\nIf omitted: Use the manually selected lineage.\nConditions: Needs the eukaryota member, placement resources for this edition and any selected descendant. Existing sepp_output and sepp_tmp under the chosen output are cleared by upstream. Use a fresh work directory.\nExample: Enable --autolineage with an appropriate library, genome FASTA and writable output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--autolineage"
          }
        },
        {
          "id": "retrocopy",
          "label": "Report retrocopies separately",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--retrocopy"
          },
          "doc": "Purpose: Give qualifying intronless copies their own R category in assembly-mode summaries.\nValue: A switch without an argument.\nIf omitted: Count retrocopies with duplicated markers and omit the R row.\nConditions: Requires the genome/alignment classification branch. The protein-only table has different categories.\nExample: Enable --retrocopy to report R even when its count is zero.",
          "taffish:cli": {
            "origin": "local",
            "long": "--retrocopy"
          }
        },
        {
          "id": "sepp_execute_path",
          "label": "Executable path for run_sepp.py",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--sepp_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the run_sepp.py executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: Only the automatic lineage branch starts SEPP.\nExample: Use /opt/conda/bin/run_sepp.py.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sepp_execute_path"
          }
        },
        {
          "id": "min_diff",
          "label": "Separation of the two best candidates",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--min_diff"
          },
          "doc": "Purpose: Set the relative difference in the combined identity-and-length score needed to choose the top candidate alone.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.2.\nConditions: Small differences keep both groups for comparison.\nExample: Use 0.1 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_diff"
          }
        },
        {
          "id": "min_identity",
          "label": "Compatibility identity threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--min_identity"
          },
          "doc": "Purpose: Accept the identity option present in this release's CLI.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.4.\nConditions: The active length-based classification passes zero to its internal evaluator; setting this option does not apply the advertised identity filter.\nExample: Use 0.99 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_identity"
          }
        },
        {
          "id": "min_length_percent",
          "label": "Compatibility mapped-length fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--min_length_percent"
          },
          "doc": "Purpose: Accept the mapped-length fraction exposed by this release's parser.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.6.\nConditions: The parser stores the value; the active classification path does not apply it as an additional length filter.\nExample: Use 0.99 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length_percent"
          }
        },
        {
          "id": "min_complete",
          "label": "Deprecated completeness threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--min_complete"
          },
          "doc": "Purpose: Read an older invocation that still supplies a completeness threshold.\nValue: A real number expressed as a fraction.\nIf omitted: Leave the compatibility option unset; no warning is emitted.\nConditions: An explicit value emits a warning on stderr and is ignored. Length cutoffs from the lineage control classification.\nExample: Use 0.9 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_complete"
          }
        },
        {
          "id": "min_rise",
          "label": "Relative length advantage",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 57,
            "prefix": "--min_rise"
          },
          "doc": "Purpose: Set the extra relative length needed for a competing classification to take precedence.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.5.\nConditions: Used during competing candidate classification; it is not a general minimum gene length.\nExample: Use 0.7 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_rise"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "Open the chosen output's summary.txt for S/D/F/I/M, optional R and marker count N. Inspect full_table.tsv and full_table_busco_format.tsv under the lineage directory for per-marker assignments; miniprot_output.gff is the original alignment. N counts distinct marker IDs present in the parsed alignment and the lineage score cutoffs. The header reads the dataset metadata. In one controlled run the header named 9 BUSCOs and the computed N was 1. The summary categories are single-copy, duplicated, fragmented, interspaced and missing, with retrocopy reported when requested.",
          "outputBinding": {
            "glob": [
              "*/summary.txt",
              "*/*/full_table.tsv",
              "*/*/full_table_busco_format.tsv",
              "*/*/detected_genes.gff",
              "*/*/gene_marker.fasta",
              "*/*/miniprot_output.gff",
              "*/*/translated_protein.fasta"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL gathers the listed primary names for a job-relative output directory one level below the work directory. Additional intermediates, nested custom destinations and absolute paths require separate retrieval. Diagnostics remain in stderr."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "lineage"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-assembly-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "assembly_path"
              }
            },
            "doc": "This operation requires assembly_path when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-output-dir",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "output_dir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "output_dir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires output_dir when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "single-library-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one input representation for the native library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "lineage-selection",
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
                        "input": "lineage"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "lineage"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "autolineage"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "autolineage"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Select a named lineage or request automatic placement.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "contigs-nonempty",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "specified_contigs"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "The contig option takes at least one name.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "lineage"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-run-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "manual",
            "label": "Assess an assembly with a chosen lineage",
            "doc": "Provide contigs and the correct reference library. Inspect results/summary.txt and results/toy_odb12.2/full_table.tsv. In the one-marker example the denominator is 1 and one marker is single-copy.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "lineage"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "lineage"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide contigs and the correct reference library. Inspect results/summary.txt and results/toy_odb12.2/full_table.tsv. In the one-marker example the denominator is 1 and one marker is single-copy.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/compleasm-db"
                  }
                ]
              },
              {
                "key": "adjust",
                "doc": "Restrict to named contigs, report the retrocopy category and supply compatibility options. The deprecated threshold emits a warning.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/compleasm-db"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "specified_contigs"
                    },
                    "value": [
                      "chr1",
                      "unused"
                    ]
                  },
                  {
                    "ref": {
                      "input": "outs"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "retrocopy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "min_diff"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "min_identity"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_length_percent"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_complete"
                    },
                    "value": 0.9
                  },
                  {
                    "ref": {
                      "input": "min_rise"
                    },
                    "value": 0.7
                  },
                  {
                    "ref": {
                      "input": "miniprot_execute_path"
                    },
                    "value": "/opt/conda/bin/miniprot"
                  },
                  {
                    "ref": {
                      "input": "hmmsearch_execute_path"
                    },
                    "value": "/opt/conda/bin/hmmsearch"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-manual",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assembly_path"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "autolineage"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "autolineage"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/managed-run",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "automatic",
            "label": "Infer a lineage before final assessment",
            "doc": "Supply a prepared root containing eukaryota, matching placement files and possible descendants. Use a new output directory for SEPP work. The release code and the missing-placement error were verified; a full placement run with production resources is outside this replay.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "odb"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "lineage"
              },
              {
                "input": "library_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "odb"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "library_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a prepared root containing eukaryota, matching placement files and possible descendants. Use a new output directory for SEPP work. The release code and the missing-placement error were verified; a full placement run with production resources is outside this replay.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "auto-results"
                  },
                  {
                    "ref": {
                      "input": "autolineage"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "sepp_execute_path"
                    },
                    "value": "/opt/conda/bin/run_sepp.py"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/compleasm-db"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-automatic",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assembly_path"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "autolineage"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "autolineage"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Find the outputs",
            "doc": "Open the chosen output's summary.txt for S/D/F/I/M, optional R and marker count N. Inspect full_table.tsv and full_table_busco_format.tsv under the lineage directory for per-marker assignments; miniprot_output.gff is the original alignment. N counts distinct marker IDs present in the parsed alignment and the lineage score cutoffs. The header reads the dataset metadata. In one controlled run the header named 9 BUSCOs and the computed N was 1. The summary categories are single-copy, duplicated, fragmented, interspaced and missing, with retrocopy reported when requested.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#upstream",
      "class": "CommandLineTool",
      "label": "Choose a subcommand (original CLI)",
      "doc": "This is the original CLI. Run and protein may refresh a mutable cache and request additional resources. Analyze reads the supplied lineage files directly. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm-upstream"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#upstream-version",
            "#upstream-download",
            "#upstream-list",
            "#upstream-protein",
            "#upstream-miniprot",
            "#upstream-analyze",
            "#upstream-run"
          ]
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Choose a native subcommand",
            "doc": "Display the six native subcommands. Choose run for an assembly, analyze for an existing alignment, protein for a proteome, miniprot to align, or download/list for resource management.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the six native subcommands. Choose run for an assembly, analyze for an existing alignment, protein for a proteome, miniprot to align, or download/list for resource management.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      }
    },
    {
      "id": "#upstream-version",
      "class": "CommandLineTool",
      "label": "Read the native version",
      "doc": "Display the executable name and software version 0.2.10 on stdout. Both -v and --version select the version action.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm-upstream",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the executable name and version on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Read the executable name and version on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The version query needs no inputs."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
            "inputs": []
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Read the native version",
            "doc": "Display the executable name and software version 0.2.10 on stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the executable name and software version 0.2.10 on stdout.",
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
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-version",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the executable name and version on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The version query needs no inputs.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      }
    },
    {
      "id": "#upstream-download",
      "class": "CommandLineTool",
      "label": "Obtain lineage caches (original CLI)",
      "doc": "This is the original CLI. Run and protein may refresh a mutable cache and request additional resources. Analyze reads the supplied lineage files directly. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm-upstream",
        "download"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "lineages",
          "label": "Lineages to obtain",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 150,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Select the upstream lineage names for the mutable download cache.\nValue: One or more lineage names as separate arguments, in order. Each argument may also contain comma-separated names.\nIf omitted: The native parser requires at least one name.\nConditions: Use a writable cache and the matching --odb edition. This command can refresh metadata and fetch eukaryota and placement resources too.\nExample: Use [\"toy\", \"eukaryota\"] with the prepared offline replay cache."
        },
        {
          "id": "library_path",
          "label": "Stage a library directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use an existing directory staged for the job. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the current working directory.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use library as a staged Directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Use a backend-visible library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use a backend-visible path string, such as a mounted directory or writable relative cache name. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the current working directory.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use /compleasm-db for a verified mounted root, or manual-library for a job-local cache.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "OrthoDB edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset edition used to resolve names or filter local completion markers.\nValue: One edition string matching the local data, for example odb10, odb12 or odb12.2.\nIf omitted: Use odb12. The bundled resource examples explicitly select odb12.2.\nConditions: The general CLI accepts text. The managed installer verifies full IDs against a fixed catalog; an edition alone does not install data.\nExample: Use odb12.2 for toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "lineages"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-lineages",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "lineages"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "lineages"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "This operation requires lineages when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "single-library-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one input representation for the native library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "lineages"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-download-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "cache",
            "label": "Populate or reuse an upstream cache",
            "doc": "Provide one or more lineage names. The example reads an existing cache with its markers and catalog. To retain new downloads, use a persistent backend-visible writable cache. Upstream also initializes eukaryota and placement resources. The offline example uses existing completion markers and a cached catalog; no fresh online transfer was tested.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "lineages"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "lineages"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one or more lineage names. The example reads an existing cache with its markers and catalog. To retain new downloads, use a persistent backend-visible writable cache. Upstream also initializes eukaryota and placement resources. The offline example uses existing completion markers and a cached catalog; no fresh online transfer was tested.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "lineages"
                    },
                    "value": [
                      "toy",
                      "eukaryota"
                    ]
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              },
              {
                "key": "comma",
                "doc": "The native parser also splits a single comma-separated argument into the same two lineage names.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "lineages"
                    },
                    "value": [
                      "toy,eukaryota"
                    ]
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cache",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineages"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "lineages"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-download-cache",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "cache",
            "label": "Mutable upstream cache",
            "doc": "The upstream downloader may write the catalog, marker files, placement files and lineage directories in -L. Existing markers can skip retrieval.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#upstream-list",
      "class": "CommandLineTool",
      "label": "List available lineages (original CLI)",
      "doc": "This is the original CLI. Run and protein may refresh a mutable cache and request additional resources. Analyze reads the supplied lineage files directly. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm-upstream",
        "list"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "remote",
          "label": "List remote catalog names",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--remote"
          },
          "doc": "Purpose: List the lineage keys in upstream's resource catalog.\nValue: A switch without an argument.\nIf omitted: The remote catalog is not listed.\nConditions: Can be combined with --local. Remote lookup checks the catalog hash online; a cached file_versions.tsv can be used when it is unreachable.\nExample: Enable --remote with a job-local writable cache.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remote"
          }
        },
        {
          "id": "local",
          "label": "List local lineage markers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--local"
          },
          "doc": "Purpose: Print names whose completion-marker suffix matches the selected edition.\nValue: A switch without an argument.\nIf omitted: The local names are not listed.\nConditions: An explicit readable -L directory is required. This action accepts a marker alone and does not verify that the actual library is complete.\nExample: Enable --local.",
          "taffish:cli": {
            "origin": "local",
            "long": "--local"
          }
        },
        {
          "id": "odb",
          "label": "OrthoDB edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset edition used to resolve names or filter local completion markers.\nValue: One edition string matching the local data, for example odb10, odb12 or odb12.2.\nIf omitted: Use odb12. The bundled resource examples explicitly select odb12.2.\nConditions: The general CLI accepts text. The managed installer verifies full IDs against a fixed catalog; an edition alone does not install data.\nExample: Use odb12.2 for toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "library_path",
          "label": "Stage a library directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 15,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use an existing directory staged for the job. Accepted spellings include -L, --library_path.\nIf omitted: Local listing requires an explicit directory. Remote-only listing defaults to mb_downloads.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use library as a staged Directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Use a backend-visible library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 16,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use a backend-visible path string, such as a mounted directory or writable relative cache name. Accepted spellings include -L, --library_path.\nIf omitted: Local listing requires an explicit directory. Remote-only listing defaults to mb_downloads.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use /compleasm-db for a verified mounted root, or manual-library for a job-local cache.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "remote"
              },
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "single-library-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one input representation for the native library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "list-mode",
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
                        "input": "remote"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "remote"
                      },
                      "value": true
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "local"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "local"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Select local, remote or both.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "local-library",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "library_path"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "library_location"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "library_location"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "doc": "Local listing requires an explicit library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "local"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "local"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "remote"
              },
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-list-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "local",
            "label": "List locally marked lineages",
            "doc": "Read a visible directory. Only file names ending in the chosen edition's .done suffix are listed, in the order supplied by the filesystem. Use compleasm-db verification separately for an installed managed root.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "remote"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a visible directory. Only file names ending in the chosen edition's .done suffix are listed, in the order supplied by the filesystem. Use compleasm-db verification separately for an installed managed root.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              },
              {
                "key": "mounted",
                "doc": "With TAFFISH_COMPLEASM_DB_PATH set to a verified host directory, list markers on its read-only container mount.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/compleasm-db"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-local",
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
                            "input": "local"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "local"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "library_path"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "library_location"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "library_location"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "remote"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "remote"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-list-local",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "remote",
            "label": "Inspect the upstream catalog",
            "doc": "The upstream implementation checks its remote hash and falls back to the local file_versions.tsv if contact fails. It prints catalog lineage keys across editions; --odb alone does not filter this remote table.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "remote"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "remote"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The upstream implementation checks its remote hash and falls back to the local file_versions.tsv if contact fails. It prints catalog lineage keys across editions; --odb alone does not filter this remote table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "remote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-remote",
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
                            "input": "remote"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "remote"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "local"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "local"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-list-remote",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "both",
            "label": "List local markers and catalog entries",
            "doc": "The local section comes first, followed by the remote catalog section. Supply a directory readable for local markers and writable for normal upstream refresh.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "local"
              },
              {
                "input": "remote"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "local"
              },
              {
                "input": "remote"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The local section comes first, followed by the remote catalog section. Supply a directory readable for local markers and writable for normal upstream refresh.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "remote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-both",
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
                            "input": "local"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "local"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "remote"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "remote"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "library_path"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "library_location"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "library_location"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-list-both",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#upstream-protein",
      "class": "CommandLineTool",
      "label": "Assess protein completeness (original CLI)",
      "doc": "This is the original CLI. Run and protein may refresh a mutable cache and request additional resources. Analyze reads the supplied lineage files directly. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm-upstream",
        "protein"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "proteins",
          "label": "Sample proteins",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-p",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assess completeness of the sample's predicted protein set against lineage marker profiles.\nValue: One protein FASTA. Record identifiers distinguish different matches. Accepted spellings include -p, --proteins.\nIf omitted: Protein assessment requires this file.\nConditions: Use the protein entry for an existing proteome. Select run to assess an assembly.\nExample: Use proteins.faa; paired.faa in the additional example contains two named copies.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--proteins"
          }
        },
        {
          "id": "lineage",
          "label": "Marker lineage",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the group whose single-copy orthologs will be evaluated.\nValue: One lineage name. Native code takes the portion before the first underscore and appends the selected OrthoDB edition. Accepted spellings include -l, --lineage.\nIf omitted: The native parser requires a lineage for this task.\nConditions: With --autolineage the assembly workflow starts from eukaryota. For manual selection use a library containing the requested member.\nExample: Use toy with --odb odb12.2 and the matching test library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--lineage"
          }
        },
        {
          "id": "outdir",
          "label": "Results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this task's alignment or completeness files under the chosen directory.\nValue: One output directory name. A relative name is created below the job working directory. Accepted spellings include -o, --outdir.\nIf omitted: Analysis or alignment requires an output destination.\nConditions: Use a fresh writable directory with an existing parent and a path without whitespace. Completion markers can reuse prior files; protein summaries append another block on repeat.\nExample: Use results as the output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--outdir"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers.\nValue: An integer count. Use 1 or more for an analysis. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Some component processes still use one CPU per marker. Allocate workers within the available CPUs.\nExample: Use 1 for the small fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "library_path",
          "label": "Stage a library directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use an existing directory staged for the job. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the current working directory.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use library as a staged Directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Use a backend-visible library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 19,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use a backend-visible path string, such as a mounted directory or writable relative cache name. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the current working directory.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use /compleasm-db for a verified mounted root, or manual-library for a job-local cache.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "OrthoDB edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset edition used to resolve names or filter local completion markers.\nValue: One edition string matching the local data, for example odb10, odb12 or odb12.2.\nIf omitted: Use odb12. The bundled resource examples explicitly select odb12.2.\nConditions: The general CLI accepts text. The managed installer verifies full IDs against a fixed catalog; an edition alone does not install data.\nExample: Use odb12.2 for toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "hmmsearch_execute_path",
          "label": "Executable path for hmmsearch",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--hmmsearch_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the hmmsearch executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: The executable must be accessible inside the release backend. Paths with whitespace can be split by upstream.\nExample: Use /opt/conda/bin/hmmsearch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmsearch_execute_path"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "Read full_table.tsv in the output root for per-marker protein hits. A duplicated marker may occupy multiple rows but contributes once to D and N in summary.txt. N counts distinct marker groups represented by the HMM output and the lineage score cutoffs. In the two-copy fixture D is one marker and full_table.tsv lists two protein IDs. Reusing an output directory can append another summary block.",
          "outputBinding": {
            "glob": [
              "*/summary.txt",
              "*/full_table.tsv",
              "*/protein_hmmsearch.done"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL gathers the listed primary names for a job-relative output directory one level below the work directory. Additional intermediates, nested custom destinations and absolute paths require separate retrieval. Diagnostics remain in stderr."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "proteins"
              },
              {
                "input": "lineage"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-proteins",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "proteins"
              }
            },
            "doc": "This operation requires proteins when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-lineage",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "lineage"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "lineage"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires lineage when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-outdir",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "outdir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "outdir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires outdir when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "single-library-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one input representation for the native library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "workers-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Protein marker searches need a positive worker count.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "threads"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "proteins"
              },
              {
                "input": "lineage"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-protein-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "proteome",
            "label": "Assess a predicted protein set",
            "doc": "Provide protein FASTA and a matching marker library. Read results/summary.txt for S/D/F/M and N, and results/full_table.tsv for the protein identifiers assigned to each marker. N counts marker groups.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "proteins"
              },
              {
                "input": "lineage"
              },
              {
                "input": "outdir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_location"
              },
              {
                "input": "hmmsearch_execute_path"
              }
            ],
            "common": [
              {
                "input": "proteins"
              },
              {
                "input": "lineage"
              },
              {
                "input": "outdir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide protein FASTA and a matching marker library. Read results/summary.txt for S/D/F/M and N, and results/full_table.tsv for the protein identifiers assigned to each marker. N counts marker groups.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              },
              {
                "key": "copies",
                "doc": "Two differently named matching proteins give D:100.00%, 1 and two Duplicated rows for marker 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "hmmsearch_execute_path"
                    },
                    "value": "/opt/conda/bin/hmmsearch"
                  }
                ]
              },
              {
                "key": "missing",
                "doc": "The short control has no accepted marker hit. Read the single Missing row and M:100.00%, 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "no-hit.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-proteome",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "proteins"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "outdir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "outdir"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-protein",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Find the outputs",
            "doc": "Read full_table.tsv in the output root for per-marker protein hits. A duplicated marker may occupy multiple rows but contributes once to D and N in summary.txt. N counts distinct marker groups represented by the HMM output and the lineage score cutoffs. In the two-copy fixture D is one marker and full_table.tsv lists two protein IDs. Reusing an output directory can append another summary block.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#upstream-miniprot",
      "class": "CommandLineTool",
      "label": "Align lineage proteins (original CLI)",
      "doc": "This is the original CLI. Run and protein may refresh a mutable cache and request additional resources. Analyze reads the supplied lineage files directly. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm-upstream",
        "miniprot"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "assembly",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the assembled nucleotide contigs to align to reference proteins.\nValue: One readable nucleotide FASTA file. Contig identifiers are used in the alignment table. Accepted spellings include -a, --assembly.\nIf omitted: This analysis needs an assembly; help can run without it.\nConditions: Use paths without whitespace in the backend. A contig restriction later refers to the FASTA identifiers.\nExample: Use genome.fa containing the sample assembly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--assembly"
          }
        },
        {
          "id": "protein",
          "label": "Reference proteins",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-p",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Align these protein sequences to the supplied assembly.\nValue: One protein FASTA. For subsequent Compleasm analysis use the lineage reference proteins with their original identifiers. Accepted spellings include -p, --protein.\nIf omitted: The alignment needs both protein and assembly FASTA.\nConditions: A generic protein FASTA can produce alignments but unrelated names do not identify lineage markers for analyze.\nExample: Use reference.faa from the chosen lineage.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--protein"
          }
        },
        {
          "id": "outdir",
          "label": "Results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this task's alignment or completeness files under the chosen directory.\nValue: One output directory name. A relative name is created below the job working directory. Accepted spellings include -o, --outdir.\nIf omitted: Analysis or alignment requires an output destination.\nConditions: Use a fresh writable directory with an existing parent and a path without whitespace. Completion markers can reuse prior files; protein summaries append another block on repeat.\nExample: Use results as the output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--outdir"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers.\nValue: An integer count. Use 1 or more for an analysis. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Some component processes still use one CPU per marker. Allocate workers within the available CPUs.\nExample: Use 1 for the small fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "outs",
          "label": "Relative alignment-score cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--outs"
          },
          "doc": "Purpose: Pass the minimum fraction of the best alignment score to miniprot.\nValue: A real-valued score ratio, normally from zero to one.\nIf omitted: The parser passes 0.95. The run help also displays a conflicting bracketed 0.99.\nConditions: This affects the alignment stage. Existing alignment completion markers can skip that stage.\nExample: Use 0.8 to retain alignments scoring at least 80% of the best score.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outs"
          }
        },
        {
          "id": "miniprot_execute_path",
          "label": "Executable path for miniprot",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--miniprot_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the miniprot executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: The executable must be accessible inside the release backend. Paths with whitespace can be split by upstream.\nExample: Use /opt/conda/bin/miniprot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--miniprot_execute_path"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "Read miniprot_output.gff in the named directory and look for miniprot.done. The completion marker alone does not establish that the GFF is present or valid.",
          "outputBinding": {
            "glob": [
              "*/miniprot_output.gff",
              "*/miniprot.done"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL gathers the listed primary names for a job-relative output directory one level below the work directory. Additional intermediates, nested custom destinations and absolute paths require separate retrieval. Diagnostics remain in stderr."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-assembly",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "assembly"
              }
            },
            "doc": "This operation requires assembly when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-protein",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "protein"
              }
            },
            "doc": "This operation requires protein when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-outdir",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "outdir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "outdir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires outdir when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-miniprot-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "align",
            "label": "Align reference proteins to an assembly",
            "doc": "Give an assembly and the matching protein FASTA. Read results/miniprot_output.gff and its completion marker. A pre-existing miniprot.done can skip work even when the alignment is missing.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              }
            ],
            "common": [
              {
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give an assembly and the matching protein FASTA. Read results/miniprot_output.gff and its completion marker. A pre-existing miniprot.done can skip work even when the alignment is missing.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  }
                ]
              },
              {
                "key": "options",
                "doc": "Select one worker and an explicit score ratio and executable.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "outs"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "miniprot_execute_path"
                    },
                    "value": "/opt/conda/bin/miniprot"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-align",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assembly"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "protein"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "outdir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "outdir"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-align",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Find the outputs",
            "doc": "Read miniprot_output.gff in the named directory and look for miniprot.done. The completion marker alone does not establish that the GFF is present or valid.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#upstream-analyze",
      "class": "CommandLineTool",
      "label": "Classify an existing alignment (original CLI)",
      "doc": "This is the original CLI. Run and protein may refresh a mutable cache and request additional resources. Analyze reads the supplied lineage files directly. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm-upstream",
        "analyze"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "gff",
          "label": "Miniprot alignment with translations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Classify an existing alignment against the selected lineage.\nValue: One Compleasm-compatible miniprot GFF containing its PAF/translation records and original marker identifiers. Accepted spellings include -g, --gff.\nIf omitted: Analyzing existing alignments requires this file.\nConditions: A generic feature-only GFF lacks the records used here. Match its reference proteins to the lineage library.\nExample: Use alignment.gff made from genome.fa and the lineage reference proteins.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g",
            "long": "--gff"
          }
        },
        {
          "id": "lineage",
          "label": "Marker lineage",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the group whose single-copy orthologs will be evaluated.\nValue: One lineage name. Native code takes the portion before the first underscore and appends the selected OrthoDB edition. Accepted spellings include -l, --lineage.\nIf omitted: The native parser requires a lineage for this task.\nConditions: With --autolineage the assembly workflow starts from eukaryota. For manual selection use a library containing the requested member.\nExample: Use toy with --odb odb12.2 and the matching test library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--lineage"
          }
        },
        {
          "id": "output_dir",
          "label": "Results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this task's alignment or completeness files under the chosen directory.\nValue: One output directory name. A relative name is created below the job working directory. Accepted spellings include -o, --output_dir.\nIf omitted: Analysis or alignment requires an output destination.\nConditions: Use a fresh writable directory with an existing parent and a path without whitespace. Completion markers can reuse prior files; protein summaries append another block on repeat.\nExample: Use results as the output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output_dir"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers.\nValue: An integer count. Use 1 or more for an analysis. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Some component processes still use one CPU per marker. Allocate workers within the available CPUs.\nExample: Use 1 for the small fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "library_path",
          "label": "Stage a library directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: The original analyze path reads the lineage files directly; unlike the managed entry it does not validate a TAFFISH library manifest.\nValue: Use an existing directory staged for the job. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the current working directory.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace.\nExample: Use library as a staged Directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Use a backend-visible library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 19,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: The original analyze path reads the lineage files directly; unlike the managed entry it does not validate a TAFFISH library manifest.\nValue: Use a backend-visible path string, such as a mounted directory or writable relative cache name. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the current working directory.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace.\nExample: Use /compleasm-db for a verified mounted root, or manual-library for a job-local cache.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "OrthoDB edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset edition used to resolve names or filter local completion markers.\nValue: One edition string matching the local data, for example odb10, odb12 or odb12.2.\nIf omitted: Use odb12. The bundled resource examples explicitly select odb12.2.\nConditions: The general CLI accepts text. The managed installer verifies full IDs against a fixed catalog; an edition alone does not install data.\nExample: Use odb12.2 for toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "hmmsearch_execute_path",
          "label": "Executable path for hmmsearch",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--hmmsearch_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the hmmsearch executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: The executable must be accessible inside the release backend. Paths with whitespace can be split by upstream.\nExample: Use /opt/conda/bin/hmmsearch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmsearch_execute_path"
          }
        },
        {
          "id": "specified_contigs",
          "label": "Contigs to include",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--specified_contigs",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Restrict the classification to named assembly contigs.\nValue: One or more exact contig identifiers as separate arguments after the flag.\nIf omitted: Evaluate all contigs in the alignment.\nConditions: When reliable hits exist the program reports an error if none of the requested names occurs. This form preserves item order.\nExample: Use [\"chr1\", \"unused\"] to include chr1 when the second name is absent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--specified_contigs"
          }
        },
        {
          "id": "retrocopy",
          "label": "Report retrocopies separately",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--retrocopy"
          },
          "doc": "Purpose: Give qualifying intronless copies their own R category in assembly-mode summaries.\nValue: A switch without an argument.\nIf omitted: Count retrocopies with duplicated markers and omit the R row.\nConditions: Requires the genome/alignment classification branch. The protein-only table has different categories.\nExample: Enable --retrocopy to report R even when its count is zero.",
          "taffish:cli": {
            "origin": "local",
            "long": "--retrocopy"
          }
        },
        {
          "id": "min_diff",
          "label": "Separation of the two best candidates",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--min_diff"
          },
          "doc": "Purpose: Set the relative difference in the combined identity-and-length score needed to choose the top candidate alone.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.2.\nConditions: Small differences keep both groups for comparison.\nExample: Use 0.1 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_diff"
          }
        },
        {
          "id": "min_identity",
          "label": "Compatibility identity threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--min_identity"
          },
          "doc": "Purpose: Accept the identity option present in this release's CLI.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.4.\nConditions: The active length-based classification passes zero to its internal evaluator; setting this option does not apply the advertised identity filter.\nExample: Use 0.99 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_identity"
          }
        },
        {
          "id": "min_length_percent",
          "label": "Compatibility mapped-length fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--min_length_percent"
          },
          "doc": "Purpose: Accept the mapped-length fraction exposed by this release's parser.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.6.\nConditions: The parser stores the value; the active classification path does not apply it as an additional length filter.\nExample: Use 0.99 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length_percent"
          }
        },
        {
          "id": "min_complete",
          "label": "Deprecated completeness threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--min_complete"
          },
          "doc": "Purpose: Read an older invocation that still supplies a completeness threshold.\nValue: A real number expressed as a fraction.\nIf omitted: Leave the compatibility option unset; no warning is emitted.\nConditions: An explicit value emits a warning on stderr and is ignored. Length cutoffs from the lineage control classification.\nExample: Use 0.9 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_complete"
          }
        },
        {
          "id": "min_rise",
          "label": "Relative length advantage",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--min_rise"
          },
          "doc": "Purpose: Set the extra relative length needed for a competing classification to take precedence.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.5.\nConditions: Used during competing candidate classification; it is not a general minimum gene length.\nExample: Use 0.7 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_rise"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "Read summary.txt in the output root, and the native and BUSCO-style full tables, detected gene GFF and marker proteins in its lineage subdirectory. Dataset metadata in the header can differ from the observed denominator N. N counts distinct marker IDs present in the parsed alignment and the lineage score cutoffs. The header reads the dataset metadata. In one controlled run the header named 9 BUSCOs and the computed N was 1. The summary categories are single-copy, duplicated, fragmented, interspaced and missing, with retrocopy reported when requested.",
          "outputBinding": {
            "glob": [
              "*/summary.txt",
              "*/*/full_table.tsv",
              "*/*/full_table_busco_format.tsv",
              "*/*/detected_genes.gff",
              "*/*/gene_marker.fasta",
              "*/*/translated_protein.fasta"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL gathers the listed primary names for a job-relative output directory one level below the work directory. Additional intermediates, nested custom destinations and absolute paths require separate retrieval. Diagnostics remain in stderr."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-gff",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "gff"
              }
            },
            "doc": "This operation requires gff when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-lineage",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "lineage"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "lineage"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires lineage when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-output-dir",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "output_dir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "output_dir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires output_dir when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "single-library-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one input representation for the native library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "contigs-nonempty",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "specified_contigs"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "The contig option takes at least one name.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-analyze-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "score",
            "label": "Score an existing alignment",
            "doc": "Supply a miniprot alignment with translations and matching marker IDs. Read the summary in the output root and the two marker tables in the lineage subdirectory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_location"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a miniprot alignment with translations and matching marker IDs. Read the summary in the output root and the two marker tables in the lineage subdirectory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-score",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gff"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "specified_contigs"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "specified_contigs"
                            },
                            "min": 1
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-analyze",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "contigs",
            "label": "Score selected contigs",
            "doc": "Select one or more contig IDs from that alignment. With reliable hits but no matching contig the command fails. The example keeps chr1 and separately displays the R category.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "threads"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "help"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "threads"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              },
              {
                "input": "hmmsearch_execute_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select one or more contig IDs from that alignment. With reliable hits but no matching contig the command fails. The example keeps chr1 and separately displays the R category.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  },
                  {
                    "ref": {
                      "input": "specified_contigs"
                    },
                    "value": [
                      "chr1",
                      "unused"
                    ]
                  },
                  {
                    "ref": {
                      "input": "retrocopy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_diff"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "min_identity"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_length_percent"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_complete"
                    },
                    "value": 0.9
                  },
                  {
                    "ref": {
                      "input": "min_rise"
                    },
                    "value": 0.7
                  },
                  {
                    "ref": {
                      "input": "hmmsearch_execute_path"
                    },
                    "value": "/opt/conda/bin/hmmsearch"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-contigs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gff"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "specified_contigs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "specified_contigs"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-analyze-contigs",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Find the outputs",
            "doc": "Read summary.txt in the output root, and the native and BUSCO-style full tables, detected gene GFF and marker proteins in its lineage subdirectory. Dataset metadata in the header can differ from the observed denominator N. N counts distinct marker IDs present in the parsed alignment and the lineage score cutoffs. The header reads the dataset metadata. In one controlled run the header named 9 BUSCOs and the computed N was 1. The summary categories are single-copy, duplicated, fragmented, interspaced and missing, with retrocopy reported when requested.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#upstream-run",
      "class": "CommandLineTool",
      "label": "Assess genome completeness (original CLI)",
      "doc": "This is the original CLI. Run and protein may refresh a mutable cache and request additional resources. Analyze reads the supplied lineage files directly. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm-upstream",
        "run"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "assembly_path",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the assembled nucleotide contigs to align to reference proteins.\nValue: One readable nucleotide FASTA file. Contig identifiers are used in the alignment table. Accepted spellings include -a, --assembly_path.\nIf omitted: This analysis needs an assembly; help can run without it.\nConditions: Use paths without whitespace in the backend. A contig restriction later refers to the FASTA identifiers.\nExample: Use genome.fa containing the sample assembly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--assembly_path"
          }
        },
        {
          "id": "output_dir",
          "label": "Results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this task's alignment or completeness files under the chosen directory.\nValue: One output directory name. A relative name is created below the job working directory. Accepted spellings include -o, --output_dir.\nIf omitted: Analysis or alignment requires an output destination.\nConditions: Use a fresh writable directory with an existing parent and a path without whitespace. Completion markers can reuse prior files; protein summaries append another block on repeat.\nExample: Use results as the output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output_dir"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers.\nValue: An integer count. Use 1 or more for an analysis. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Some component processes still use one CPU per marker. Allocate workers within the available CPUs.\nExample: Use 1 for the small fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "lineage",
          "label": "Marker lineage",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the group whose single-copy orthologs will be evaluated.\nValue: One lineage name. Native code takes the portion before the first underscore and appends the selected OrthoDB edition. Accepted spellings include -l, --lineage.\nIf omitted: Choose --autolineage to infer a lineage. With neither selection the command exits with a usage error.\nConditions: With --autolineage the assembly workflow starts from eukaryota. For manual selection use a library containing the requested member.\nExample: Use toy with --odb odb12.2 and the matching test library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--lineage"
          }
        },
        {
          "id": "library_path",
          "label": "Stage a library directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use an existing directory staged for the job. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the current working directory.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use library as a staged Directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Use a backend-visible library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 19,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: The upstream cache can contact the official service and write new files. Use a private writable path for remote work. Local listing reads markers only.\nValue: Use a backend-visible path string, such as a mounted directory or writable relative cache name. Accepted spellings include -L, --library_path.\nIf omitted: Look in mb_downloads in the current working directory.\nConditions: Choose one representation for -L. Use backend-visible paths without whitespace. A staged input can be read-only or temporary. For new cache data use an explicitly writable persistent backend directory.\nExample: Use /compleasm-db for a verified mounted root, or manual-library for a job-local cache.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "OrthoDB edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset edition used to resolve names or filter local completion markers.\nValue: One edition string matching the local data, for example odb10, odb12 or odb12.2.\nIf omitted: Use odb12. The bundled resource examples explicitly select odb12.2.\nConditions: The general CLI accepts text. The managed installer verifies full IDs against a fixed catalog; an edition alone does not install data.\nExample: Use odb12.2 for toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "specified_contigs",
          "label": "Contigs to include",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--specified_contigs",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Restrict the classification to named assembly contigs.\nValue: One or more exact contig identifiers as separate arguments after the flag.\nIf omitted: Evaluate all contigs in the alignment.\nConditions: When reliable hits exist the program reports an error if none of the requested names occurs. This form preserves item order.\nExample: Use [\"chr1\", \"unused\"] to include chr1 when the second name is absent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--specified_contigs"
          }
        },
        {
          "id": "outs",
          "label": "Relative alignment-score cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--outs"
          },
          "doc": "Purpose: Pass the minimum fraction of the best alignment score to miniprot.\nValue: A real-valued score ratio, normally from zero to one.\nIf omitted: The parser passes 0.95. The run help also displays a conflicting bracketed 0.99.\nConditions: This affects the alignment stage. Existing alignment completion markers can skip that stage.\nExample: Use 0.8 to retain alignments scoring at least 80% of the best score.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outs"
          }
        },
        {
          "id": "miniprot_execute_path",
          "label": "Executable path for miniprot",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--miniprot_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the miniprot executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: The executable must be accessible inside the release backend. Paths with whitespace can be split by upstream.\nExample: Use /opt/conda/bin/miniprot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--miniprot_execute_path"
          }
        },
        {
          "id": "hmmsearch_execute_path",
          "label": "Executable path for hmmsearch",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--hmmsearch_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the hmmsearch executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: The executable must be accessible inside the release backend. Paths with whitespace can be split by upstream.\nExample: Use /opt/conda/bin/hmmsearch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmsearch_execute_path"
          }
        },
        {
          "id": "autolineage",
          "label": "Infer the lineage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--autolineage"
          },
          "doc": "Purpose: Start from eukaryota, place its marker proteins with SEPP and select the matching lineage.\nValue: A switch without an argument.\nIf omitted: Use the manually selected lineage.\nConditions: Needs the eukaryota member, placement resources for this edition and any selected descendant. Existing sepp_output and sepp_tmp under the chosen output are cleared by upstream. Use a fresh work directory.\nExample: Enable --autolineage with an appropriate library, genome FASTA and writable output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--autolineage"
          }
        },
        {
          "id": "retrocopy",
          "label": "Report retrocopies separately",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--retrocopy"
          },
          "doc": "Purpose: Give qualifying intronless copies their own R category in assembly-mode summaries.\nValue: A switch without an argument.\nIf omitted: Count retrocopies with duplicated markers and omit the R row.\nConditions: Requires the genome/alignment classification branch. The protein-only table has different categories.\nExample: Enable --retrocopy to report R even when its count is zero.",
          "taffish:cli": {
            "origin": "local",
            "long": "--retrocopy"
          }
        },
        {
          "id": "sepp_execute_path",
          "label": "Executable path for run_sepp.py",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--sepp_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the run_sepp.py executable used internally by this Compleasm task.\nValue: One executable path inside the backend.\nIf omitted: Search the program location or PATH as implemented by the release.\nConditions: Only the automatic lineage branch starts SEPP.\nExample: Use /opt/conda/bin/run_sepp.py.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sepp_execute_path"
          }
        },
        {
          "id": "min_diff",
          "label": "Separation of the two best candidates",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--min_diff"
          },
          "doc": "Purpose: Set the relative difference in the combined identity-and-length score needed to choose the top candidate alone.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.2.\nConditions: Small differences keep both groups for comparison.\nExample: Use 0.1 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_diff"
          }
        },
        {
          "id": "min_identity",
          "label": "Compatibility identity threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--min_identity"
          },
          "doc": "Purpose: Accept the identity option present in this release's CLI.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.4.\nConditions: The active length-based classification passes zero to its internal evaluator; setting this option does not apply the advertised identity filter.\nExample: Use 0.99 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_identity"
          }
        },
        {
          "id": "min_length_percent",
          "label": "Compatibility mapped-length fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--min_length_percent"
          },
          "doc": "Purpose: Accept the mapped-length fraction exposed by this release's parser.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.6.\nConditions: The parser stores the value; the active classification path does not apply it as an additional length filter.\nExample: Use 0.99 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length_percent"
          }
        },
        {
          "id": "min_complete",
          "label": "Deprecated completeness threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--min_complete"
          },
          "doc": "Purpose: Read an older invocation that still supplies a completeness threshold.\nValue: A real number expressed as a fraction.\nIf omitted: Leave the compatibility option unset; no warning is emitted.\nConditions: An explicit value emits a warning on stderr and is ignored. Length cutoffs from the lineage control classification.\nExample: Use 0.9 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_complete"
          }
        },
        {
          "id": "min_rise",
          "label": "Relative length advantage",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 57,
            "prefix": "--min_rise"
          },
          "doc": "Purpose: Set the extra relative length needed for a competing classification to take precedence.\nValue: A real number expressed as a fraction.\nIf omitted: Use 0.5.\nConditions: Used during competing candidate classification; it is not a general minimum gene length.\nExample: Use 0.7 as a fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_rise"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "Open the chosen output's summary.txt for S/D/F/I/M, optional R and marker count N. Inspect full_table.tsv and full_table_busco_format.tsv under the lineage directory for per-marker assignments; miniprot_output.gff is the original alignment. N counts distinct marker IDs present in the parsed alignment and the lineage score cutoffs. The header reads the dataset metadata. In one controlled run the header named 9 BUSCOs and the computed N was 1. The summary categories are single-copy, duplicated, fragmented, interspaced and missing, with retrocopy reported when requested.",
          "outputBinding": {
            "glob": [
              "*/summary.txt",
              "*/*/full_table.tsv",
              "*/*/full_table_busco_format.tsv",
              "*/*/detected_genes.gff",
              "*/*/gene_marker.fasta",
              "*/*/miniprot_output.gff",
              "*/*/translated_protein.fasta"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL gathers the listed primary names for a job-relative output directory one level below the work directory. Additional intermediates, nested custom destinations and absolute paths require separate retrieval. Diagnostics remain in stderr."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "lineage"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-assembly-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "assembly_path"
              }
            },
            "doc": "This operation requires assembly_path when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "needs-output-dir",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "output_dir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "output_dir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "This operation requires output_dir when help is not requested.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "single-library-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one input representation for the native library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "lineage-selection",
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
                        "input": "lineage"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "lineage"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "autolineage"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "autolineage"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Select a named lineage or request automatic placement.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "contigs-nonempty",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "specified_contigs"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "The contig option takes at least one name.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "lineage"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-run-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "manual",
            "label": "Assess an assembly with a chosen lineage",
            "doc": "Provide contigs and the correct reference library. Inspect results/summary.txt and results/toy_odb12.2/full_table.tsv. In the one-marker example the denominator is 1 and one marker is single-copy.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "lineage"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_location"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "lineage"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide contigs and the correct reference library. Inspect results/summary.txt and results/toy_odb12.2/full_table.tsv. In the one-marker example the denominator is 1 and one marker is single-copy.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  }
                ]
              },
              {
                "key": "adjust",
                "doc": "Restrict to named contigs, report the retrocopy category and supply compatibility options. The deprecated threshold emits a warning.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "manual-library"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "specified_contigs"
                    },
                    "value": [
                      "chr1",
                      "unused"
                    ]
                  },
                  {
                    "ref": {
                      "input": "outs"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "retrocopy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "min_diff"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "min_identity"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_length_percent"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_complete"
                    },
                    "value": 0.9
                  },
                  {
                    "ref": {
                      "input": "min_rise"
                    },
                    "value": 0.7
                  },
                  {
                    "ref": {
                      "input": "miniprot_execute_path"
                    },
                    "value": "/opt/conda/bin/miniprot"
                  },
                  {
                    "ref": {
                      "input": "hmmsearch_execute_path"
                    },
                    "value": "/opt/conda/bin/hmmsearch"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-manual",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assembly_path"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "autolineage"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "autolineage"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/upstream-run",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "automatic",
            "label": "Infer a lineage before final assessment",
            "doc": "Supply a prepared root containing eukaryota, matching placement files and possible descendants. Use a new output directory for SEPP work. The release code and the missing-placement error were verified; a full placement run with production resources is outside this replay.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "lineage"
              },
              {
                "input": "library_location"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "sepp_execute_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a prepared root containing eukaryota, matching placement files and possible descendants. Use a new output directory for SEPP work. The release code and the missing-placement error were verified; a full placement run with production resources is outside this replay.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "auto-results"
                  },
                  {
                    "ref": {
                      "input": "autolineage"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "auto-library"
                    }
                  },
                  {
                    "ref": {
                      "input": "sepp_execute_path"
                    },
                    "value": "/opt/conda/bin/run_sepp.py"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-automatic",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assembly_path"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "autolineage"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "autolineage"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Find the outputs",
            "doc": "Open the chosen output's summary.txt for S/D/F/I/M, optional R and marker count N. Inspect full_table.tsv and full_table_busco_format.tsv under the lineage directory for per-marker assignments; miniprot_output.gff is the original alignment. N counts distinct marker IDs present in the parsed alignment and the lineage score cutoffs. The header reads the dataset metadata. In one controlled run the header named 9 BUSCOs and the computed N was 1. The summary categories are single-copy, duplicated, fragmented, interspaced and missing, with retrocopy reported when requested.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
      "id": "#database",
      "class": "CommandLineTool",
      "label": "Prepare or verify a managed library",
      "doc": "This package helper plans, installs or verifies explicitly selected immutable datasets. Use a fresh physical root for a new selection. Use the scenarios for the inputs and outputs of this entry.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm-db"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print this command's input grammar and exit.\nValue: A switch without an argument. Accepted spellings include -h, --help.\nIf omitted: Continue with the selected operation.\nConditions: No sequence files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "lineage",
          "label": "Exact lineage selection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--lineage",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a dataset by its full catalog ID for a new immutable library.\nValue: One catalog ID per --lineage occurrence, including its edition suffix.\nIf omitted: A plan or install needs one or more selections. Verification only reads the existing root.\nConditions: Repeated selections are deduplicated and sorted. Each requested placement edition needs its matching eukaryota lineage.\nExample: Use eukaryota_odb12.2, or add eukaryota_odb12 for a second edition.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lineage"
          }
        },
        {
          "id": "lineage_again",
          "label": "Additional exact lineage",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--lineage",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a dataset by its full catalog ID for a new immutable library.\nValue: One catalog ID per --lineage occurrence, including its edition suffix.\nIf omitted: A plan or install needs one or more selections. Verification only reads the existing root.\nConditions: Repeated selections are deduplicated and sorted. Each requested placement edition needs its matching eukaryota lineage.\nExample: Use eukaryota_odb12.2, or add eukaryota_odb12 for a second edition.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lineage"
          }
        },
        {
          "id": "placement",
          "label": "Placement resource edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--placement",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Include the eukaryota placement resources for this edition.\nValue: One of odb10, odb12, odb12.2 per --placement occurrence.\nIf omitted: Select only the named lineages, without their placement resource set.\nConditions: Also specify the exact eukaryota lineage for this edition. Child lineages used later need their own selection.\nExample: Use odb12.2 together with --lineage eukaryota_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--placement"
          }
        },
        {
          "id": "placement_again",
          "label": "Second placement edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--placement",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Include the eukaryota placement resources for this edition.\nValue: One of odb10, odb12, odb12.2 per --placement occurrence.\nIf omitted: Select only the named lineages, without their placement resource set.\nConditions: Also specify the exact eukaryota lineage for this edition. Child lineages used later need their own selection.\nExample: Use odb12.2 together with --lineage eukaryota_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--placement"
          }
        },
        {
          "id": "db_root",
          "label": "Database destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--db-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the root that the installer plans, creates or verifies.\nValue: A backend path string.\nIf omitted: The helper requires --db-root for every operation except help.\nConditions: Supply a fresh child of a writable physical parent for installation. A reused root must verify with the same selection. Verification rejects a directory staged as a symlink. Where a runner uses symlinks, configure TAFFISH_COMPLEASM_DB_PATH and pass the mounted /compleasm-db path.\nExample: Use new-library for a new destination.",
          "taffish:cli": {
            "origin": "local",
            "long": "--db-root"
          }
        },
        {
          "id": "existing_root",
          "label": "Existing database root",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--db-root",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the root that the installer plans, creates or verifies.\nValue: An existing staged database Directory.\nIf omitted: The helper requires --db-root for every operation except help.\nConditions: Supply a fresh child of a writable physical parent for installation. A reused root must verify with the same selection. Verification rejects a directory staged as a symlink. Where a runner uses symlinks, configure TAFFISH_COMPLEASM_DB_PATH and pass the mounted /compleasm-db path.\nExample: Use library to verify a prepared root.",
          "taffish:cli": {
            "origin": "local",
            "long": "--db-root"
          }
        },
        {
          "id": "dry_run",
          "label": "Plan the resource selection",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--dry-run"
          },
          "doc": "Purpose: Print the fixed catalog hash, selected IDs, file names and official checksums as JSON.\nValue: A switch without an argument.\nIf omitted: Proceed with installation unless verification is selected.\nConditions: Does not fetch archives or create the root. Official byte sizes are unknown. --verify takes precedence when also selected.\nExample: Enable --dry-run to see the members of eukaryota_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dry-run"
          }
        },
        {
          "id": "verify",
          "label": "Verify a prepared resource root",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--verify"
          },
          "doc": "Purpose: Check the READY binding, selection, catalog and file inventory before printing the manifest.\nValue: A switch without an argument.\nIf omitted: Choose a plan or install operation.\nConditions: Needs an existing prepared root. In this mode lineage selection and --dry-run are ignored. A negative space reserve is rejected before verification.\nExample: Enable --verify with the existing library.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verify"
          }
        },
        {
          "id": "source_dir",
          "label": "Local archive directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--source-dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Import exact resource archives that have already been obtained.\nValue: An existing directory containing the official file names and matching checksums.\nIf omitted: A fresh install can use the public source or a previously verified private archive cache.\nConditions: The directory contains archives, not an unpacked lineage library. A wrong or missing archive fails before a completed root is exposed.\nExample: Use official-archives containing every selected archive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--source-dir"
          }
        },
        {
          "id": "reserve_gib",
          "label": "Free disk reserve",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--reserve-gib"
          },
          "doc": "Purpose: Keep a minimum amount of disk space available during resource acquisition and extraction.\nValue: A nonnegative number in GiB, where one GiB is 1,073,741,824 bytes.\nIf omitted: Use 1 GiB.\nConditions: The reserve is additional free space, not the size estimate for a lineage. A negative value fails even for plans or verification.\nExample: Use 0.5 to reserve half a GiB.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reserve-gib"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form accepts two occurrences each of --lineage and --placement. Further occurrences can be supplied by repeating the options in the native CLI."
        ],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "help"
              },
              {
                "input": "lineage"
              },
              {
                "input": "lineage_again"
              },
              {
                "input": "placement"
              },
              {
                "input": "placement_again"
              },
              {
                "input": "db_root"
              },
              {
                "input": "existing_root"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "verify"
              },
              {
                "input": "source_dir"
              },
              {
                "input": "reserve_gib"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "root-required",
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
                        "input": "db_root"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "db_root"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "existing_root"
                  }
                }
              ]
            },
            "doc": "Select a source or destination for --db-root.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            }
          },
          {
            "key": "one-root",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "db_root"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "existing_root"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation for --db-root.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "lineage-required",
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
                        "input": "lineage"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "lineage"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage_again"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "lineage_again"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "doc": "Plans and installations require at least one exact lineage.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "verify"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "verify"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "reserve-nonnegative",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "reserve_gib"
              },
              "value": 0
            },
            "doc": "The free-space reserve must be nonnegative even during verification.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reserve_gib"
                  }
                }
              ]
            }
          },
          {
            "key": "known-placement",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "placement"
                  },
                  "value": "odb10"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "placement"
                  },
                  "value": "odb12"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "placement"
                  },
                  "value": "odb12.2"
                }
              ]
            },
            "doc": "Choose odb10, odb12 or odb12.2 for placement.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "placement"
              }
            }
          },
          {
            "key": "known-placement-again",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "placement_again"
                  },
                  "value": "odb10"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "placement_again"
                  },
                  "value": "odb12"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "placement_again"
                  },
                  "value": "odb12.2"
                }
              ]
            },
            "doc": "Choose odb10, odb12 or odb12.2 for placement.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "placement_again"
              }
            }
          },
          {
            "key": "placement-odb10",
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
                        "input": "lineage"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "lineage"
                      },
                      "value": "eukaryota_odb10"
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage_again"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "lineage_again"
                      },
                      "value": "eukaryota_odb10"
                    }
                  ]
                }
              ]
            },
            "doc": "Placement for odb10 also needs the exact matching eukaryota lineage.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "verify"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "verify"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "placement"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "placement"
                          },
                          "value": "odb10"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "placement_again"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "placement_again"
                          },
                          "value": "odb10"
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "placement-odb12",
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
                        "input": "lineage"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "lineage"
                      },
                      "value": "eukaryota_odb12"
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage_again"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "lineage_again"
                      },
                      "value": "eukaryota_odb12"
                    }
                  ]
                }
              ]
            },
            "doc": "Placement for odb12 also needs the exact matching eukaryota lineage.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "verify"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "verify"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "placement"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "placement"
                          },
                          "value": "odb12"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "placement_again"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "placement_again"
                          },
                          "value": "odb12"
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "placement-odb12-2",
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
                        "input": "lineage"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "lineage"
                      },
                      "value": "eukaryota_odb12.2"
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage_again"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "lineage_again"
                      },
                      "value": "eukaryota_odb12.2"
                    }
                  ]
                }
              ]
            },
            "doc": "Placement for odb12.2 also needs the exact matching eukaryota lineage.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "verify"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "verify"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "placement"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "placement"
                          },
                          "value": "odb12.2"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "placement_again"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "placement_again"
                          },
                          "value": "odb12.2"
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the option help",
            "doc": "Display the grammar for this specific command before opening input data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "lineage"
              },
              {
                "input": "lineage_again"
              },
              {
                "input": "placement"
              },
              {
                "input": "placement_again"
              },
              {
                "input": "db_root"
              },
              {
                "input": "existing_root"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "verify"
              },
              {
                "input": "source_dir"
              },
              {
                "input": "reserve_gib"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the grammar for this specific command before opening input data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/db-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "plan",
            "label": "Preview a library selection",
            "doc": "Print the resource IDs, dates, checksums and unknown sizes from the embedded catalog. The destination is untouched.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              },
              {
                "input": "lineage"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "help"
              },
              {
                "input": "lineage_again"
              },
              {
                "input": "placement"
              },
              {
                "input": "placement_again"
              },
              {
                "input": "existing_root"
              },
              {
                "input": "verify"
              },
              {
                "input": "source_dir"
              },
              {
                "input": "reserve_gib"
              }
            ],
            "common": [
              {
                "input": "db_root"
              },
              {
                "input": "lineage"
              },
              {
                "input": "dry_run"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the resource IDs, dates, checksums and unknown sizes from the embedded catalog. The destination is untouched.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "new-library"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "placement",
                "doc": "Plan two eukaryota lineages and both placement sets.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "new-library"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12"
                  },
                  {
                    "ref": {
                      "input": "lineage_again"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "placement"
                    },
                    "value": "odb12"
                  },
                  {
                    "ref": {
                      "input": "placement_again"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "reserve_gib"
                    },
                    "value": 0.5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-plan",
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
                            "input": "dry_run"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "dry_run"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "db_root"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "db_root"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "existing_root"
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "lineage"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "lineage"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "lineage_again"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "lineage_again"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "verify"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "verify"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "library"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/db-plan",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "verify",
            "label": "Verify a library",
            "doc": "Set TAFFISH_COMPLEASM_DB_PATH to a prepared physical host directory. The wrapper mounts it at /compleasm-db read-only. The helper prints the verified per-file manifest.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              },
              {
                "input": "verify"
              },
              {
                "input": "help"
              },
              {
                "input": "lineage"
              },
              {
                "input": "lineage_again"
              },
              {
                "input": "placement"
              },
              {
                "input": "placement_again"
              },
              {
                "input": "existing_root"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "source_dir"
              },
              {
                "input": "reserve_gib"
              }
            ],
            "common": [
              {
                "input": "db_root"
              },
              {
                "input": "verify"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set TAFFISH_COMPLEASM_DB_PATH to a prepared physical host directory. The wrapper mounts it at /compleasm-db read-only. The helper prints the verified per-file manifest.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "/compleasm-db"
                  },
                  {
                    "ref": {
                      "input": "verify"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-verify",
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
                            "input": "verify"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "verify"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "db_root"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "db_root"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "existing_root"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "library"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-02/db-verify-mounted",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "install",
            "label": "Prepare a new library",
            "doc": "Select exact catalog IDs and supply a fresh child of a physical writable directory. The helper verifies cached or downloaded archives and publishes the completed root atomically. Network-backed acquisition was reviewed from source; the example presupposes access to its listed archives.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              },
              {
                "input": "lineage"
              },
              {
                "input": "help"
              },
              {
                "input": "lineage_again"
              },
              {
                "input": "placement"
              },
              {
                "input": "placement_again"
              },
              {
                "input": "existing_root"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "verify"
              },
              {
                "input": "source_dir"
              },
              {
                "input": "reserve_gib"
              }
            ],
            "common": [
              {
                "input": "db_root"
              },
              {
                "input": "lineage"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select exact catalog IDs and supply a fresh child of a physical writable directory. The helper verifies cached or downloaded archives and publishes the completed root atomically. Network-backed acquisition was reviewed from source; the example presupposes access to its listed archives.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "new-library"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-install",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "db_root"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "db_root"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "existing_root"
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "lineage"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "lineage"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "lineage_again"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "lineage_again"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "verify"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "verify"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "source_dir"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "library"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docker/compleasm_db.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "import",
            "label": "Prepare from local official archives",
            "doc": "Supply a directory containing the exact archives listed by dry-run. Successful installation writes a manifest and READY. The packaged synthetic fixture exercised installation internally; the public installer rejected an empty local archive directory in this review.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              },
              {
                "input": "lineage"
              },
              {
                "input": "source_dir"
              },
              {
                "input": "reserve_gib"
              },
              {
                "input": "help"
              },
              {
                "input": "lineage_again"
              },
              {
                "input": "placement"
              },
              {
                "input": "placement_again"
              },
              {
                "input": "existing_root"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "verify"
              }
            ],
            "common": [
              {
                "input": "db_root"
              },
              {
                "input": "lineage"
              },
              {
                "input": "source_dir"
              },
              {
                "input": "reserve_gib"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a directory containing the exact archives listed by dry-run. Successful installation writes a manifest and READY. The packaged synthetic fixture exercised installation internally; the public installer rejected an empty local archive directory in this review.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "new-library"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "source_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "official-archives"
                    }
                  },
                  {
                    "ref": {
                      "input": "reserve_gib"
                    },
                    "value": 0.5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-import",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "db_root"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "db_root"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "existing_root"
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "lineage"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "lineage"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "lineage_again"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "lineage_again"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "source_dir"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "verify"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "verify"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "library"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docker/compleasm_db.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for native help, progress, lists, plans or mode-specific summaries. Named analysis files are written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, missing resources or external tool diagnostics. An explicit --min_complete warns in run and analyze.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "library",
            "label": "Managed root and cache",
            "doc": "A completed import or download creates the immutable library, READY and manifest.json. The private archive cache is adjacent to the root. Dry-run writes its plan to stdout without publishing a library.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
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
      "id": "#package-smoke",
      "class": "CommandLineTool",
      "label": "Run a packaged completeness check",
      "doc": "This package-maintenance helper uses its own synthetic samples and temporary data.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm-smoke"
      ],
      "inputs": [
        {
          "id": "mode",
          "label": "Check to run",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fixture",
                "resource",
                "upstream-delta",
                "protein",
                "assembly",
                "negative"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1
          },
          "doc": "Purpose: Select fixture creation, a packaged resource check, upstream compatibility or a synthetic protein/assembly/negative case.\nValue: One literal mode listed in the enumeration.\nIf omitted: The helper requires a mode.\nConditions: Fixture needs a destination; the other modes operate in temporary directories.\nExample: Use protein to check a one-marker protein result."
        },
        {
          "id": "workdir",
          "label": "Synthetic fixture destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create an isolated data set for a later completeness test.\nValue: One fresh, writable directory path.\nIf omitted: Fixture mode requires a directory.\nConditions: The directory receives toy FASTA, a test archive and a verified private library.\nExample: Use example-fixture in the job directory."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Successful checks print PASS and the selected mode. Fixture mode writes test inputs to the explicit destination.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Successful checks print PASS and the selected mode. Fixture mode writes test inputs to the explicit destination."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Unknown modes or missing operands can raise a Python error; there is no native --help option."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "mode"
              },
              {
                "input": "workdir"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "mode-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            },
            "doc": "Choose a packaging check.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "fixture-directory",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "workdir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workdir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Choose a fixture destination.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "mode"
              },
              "value": "fixture"
            }
          }
        ],
        "scenarios": [
          {
            "key": "check",
            "label": "Run a packaged self-test",
            "doc": "Run the requested packaging self-test. A passing synthetic case is a check of the release fixture.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              },
              {
                "input": "workdir"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the requested packaging self-test. A passing synthetic case is a check of the release fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "protein"
                  }
                ]
              },
              {
                "key": "assembly",
                "doc": "Exercise the assembly release check.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "assembly"
                  }
                ]
              },
              {
                "key": "negative",
                "doc": "Exercise the negative release check.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "negative"
                  }
                ]
              },
              {
                "key": "upstream-delta",
                "doc": "Exercise the upstream-delta release check.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "upstream-delta"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-check",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mode"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "mode"
                        },
                        "value": "fixture"
                      }
                    }
                  ]
                },
                "doc": "Choose a self-test mode.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/package-smoke-protein",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "fixture",
            "label": "Create a synthetic test library",
            "doc": "Create the package's toy protein, assembly, reference library and local test files in a fresh writable directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              },
              {
                "input": "workdir"
              }
            ],
            "common": [
              {
                "input": "mode"
              },
              {
                "input": "workdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Create the package's toy protein, assembly, reference library and local test files in a fresh writable directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "fixture"
                  },
                  {
                    "ref": {
                      "input": "workdir"
                    },
                    "value": "example-fixture"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-fixture",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "fixture"
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "workdir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "workdir"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Select fixture and a writable output directory.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/generate-fixture",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Successful checks print PASS and the selected mode. Fixture mode writes test inputs to the explicit destination.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Unknown modes or missing operands can raise a Python error; there is no native --help option.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/image-01/parsers.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.10-r1/rev-1/native-01/result.json"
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
