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
  "taffish:entryBasis": "The tagged boltz 2.2.1-r1 release supplies the TAFFISH queries, the packaged and upstream Boltz routes, and the two package asset helpers. This descriptor contains 9 processes. Each process records its parameter, usage and result coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/boltz",
    "name": "boltz",
    "version": "2.2.1-r1",
    "command": "taf-boltz"
  },
  "$graph": [
    {
      "id": "#package-help",
      "class": "CommandLineTool",
      "label": "Read the packaged help",
      "doc": "Read the Markdown help shipped inside this launcher snapshot. Choose this query with an empty job object. The wrapper also accepts -h as the first argument.",
      "baseCommand": [
        "taf-boltz",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Query response",
          "doc": "The captured file contains the exact bytes of the packaged docs/help.md. Use it to identify the documentation that accompanied this release.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "noParameters": true,
        "basis": "This fixed query supplies the switch in baseCommand and takes no job inputs. The tagged launcher returns the report on stdout and uses stderr for diagnostics."
      },
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "The wrapper returns from this query without reading stdin."
        },
        "stdout": {
          "role": "data",
          "doc": "The captured file contains the exact bytes of the packaged docs/help.md. Use it to identify the documentation that accompanied this release."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "If the embedded help file is absent, the wrapper reports its path on standard error and exits with status 1."
        }
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "scope": [
            "The launcher reads the embedded Markdown file at lines 142–148."
          ],
          "date": "2026-11-22",
          "evidence": "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/target/taf-boltz-v2.2.1-r1"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "groups": [],
        "aliases": [],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "kind": "query",
            "level": "basic",
            "label": "Read the packaged help",
            "doc": "Read the Markdown help shipped inside this launcher snapshot. Choose this query with an empty job object.",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "empty-job",
                "doc": "Select package-help with {}. The fixed launcher switch is --help.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "report",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/target/taf-boltz-v2.2.1-r1",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "report",
            "label": "Packaged response",
            "kind": "stdout",
            "quantity": "one",
            "doc": "The captured file contains the exact bytes of the packaged docs/help.md. Use it to identify the documentation that accompanied this release.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/target/taf-boltz-v2.2.1-r1",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Exit status and diagnostics",
            "kind": "stderr",
            "quantity": "one",
            "doc": "If the embedded help file is absent, the wrapper reports its path on standard error and exits with status 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/target/taf-boltz-v2.2.1-r1",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This fixed wrapper query has no arguments to validate. The documented empty job selects exactly one switch. Its streams and exit convention come from the tagged shell branch."
        }
      }
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Identify the installed wrapper",
      "doc": "Read the packaged App identity recorded by the launcher. Choose this query with an empty job object. The wrapper also accepts -v as the first argument.",
      "baseCommand": [
        "taf-boltz",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Query response",
          "doc": "The captured text identifies the launcher artifact, package name, complete packaging version, package kind and repository. The version field identifies the TAFFISH package. It includes the release suffix.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "noParameters": true,
        "basis": "This fixed query supplies the switch in baseCommand and takes no job inputs. The tagged launcher returns the report on stdout and uses stderr for diagnostics."
      },
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "The wrapper returns from this query without reading stdin."
        },
        "stdout": {
          "role": "data",
          "doc": "The captured text identifies the launcher artifact, package name, complete packaging version, package kind and repository. The version field identifies the TAFFISH package. It includes the release suffix."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A successful identity query leaves standard error empty. Read the runner log if the launcher itself cannot be started."
        }
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "scope": [
            "The identity branch prints the metadata embedded in the tagged launcher at lines 128–138."
          ],
          "date": "2026-11-22",
          "evidence": "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/target/taf-boltz-v2.2.1-r1"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "groups": [],
        "aliases": [],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "kind": "query",
            "level": "basic",
            "label": "Identify the installed wrapper",
            "doc": "Read the packaged App identity recorded by the launcher. Choose this query with an empty job object.",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "empty-job",
                "doc": "Select package-version with {}. The fixed launcher switch is --version.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "report",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/target/taf-boltz-v2.2.1-r1",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/index-release.json"
            ]
          }
        ],
        "results": [
          {
            "key": "report",
            "label": "Packaged response",
            "kind": "stdout",
            "quantity": "one",
            "doc": "The captured text identifies the launcher artifact, package name, complete packaging version, package kind and repository. The version field identifies the TAFFISH package. It includes the release suffix.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/target/taf-boltz-v2.2.1-r1",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/index-release.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Exit status and diagnostics",
            "kind": "stderr",
            "quantity": "one",
            "doc": "A successful identity query leaves standard error empty. Read the runner log if the launcher itself cannot be started.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/target/taf-boltz-v2.2.1-r1",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/index-release.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This fixed wrapper query has no arguments to validate. The documented empty job selects exactly one switch. Its streams and exit convention come from the tagged shell branch."
        }
      }
    },
    {
      "id": "#package-compile",
      "class": "CommandLineTool",
      "label": "Inspect wrapper compilation",
      "doc": "Print the compiled shell for the default packaged command. This query consumes no dataset.",
      "baseCommand": [
        "taf-boltz",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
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
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "The fixed tag, installed upstream 2.2.1 source and the named package help define this entry.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/target/taf-boltz-v2.2.1-r1"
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
            "key": "compile",
            "label": "Read generated shell",
            "doc": "Select this fixed query with an empty job object.",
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
                "doc": "Select this fixed query with an empty job object.",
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
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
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
      "id": "#root",
      "class": "CommandLineTool",
      "label": "Choose a Boltz command",
      "doc": "Read the upstream command inventory and select predict for file or batch inference.",
      "baseCommand": [
        "taf-boltz",
        "boltz"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read this command's help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the options accepted by this entry and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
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
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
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
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "The fixed tag, installed upstream 2.2.1 source and the named package help define this entry."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#predict"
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
            "label": "Read this command's help",
            "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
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
                "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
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
      "id": "#upstream-root",
      "class": "CommandLineTool",
      "label": "Choose a Boltz command",
      "doc": "Read the upstream command inventory and select predict for file or batch inference.",
      "baseCommand": [
        "taf-boltz",
        "boltz-upstream"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read this command's help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the options accepted by this entry and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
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
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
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
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "The fixed tag, installed upstream 2.2.1 source and the named package help define this entry."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#upstream-predict"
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
            "label": "Read this command's help",
            "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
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
                "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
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
      "id": "#predict",
      "class": "CommandLineTool",
      "label": "Predict with boltz",
      "doc": "Predict structures from a single YAML/FASTA file or a flat directory of input files. The packaged entry checks the standard cache before launching prediction. An incomplete cache exits with status 66. It selects CPU on Linux/arm64 and adds --no_kernels for CPU execution. YAML protein chains need a local A3M/CSV alignment or msa: empty for an offline single-sequence example. Ligand, template and other referenced input paths must remain available inside the container. CWL stages only declared File/Directory inputs. Relative paths inside YAML are resolved by the application from its working directory, so use a shared mounted absolute path for companion files or a self-contained input. The host wrapper discovers caches through TAFFISH_BOLTZ_DATA_PATH and its documented personal/system locations, mounting them read-only at /opt/boltz-cache. Runtime environment variables are described in the package help. Model weights and chemical-component resources are external. Model inference, GPU operation and remote MSA generation are outside this local test evidence. When running this entry through CWL, place staged File/Directory paths and their resolved source paths under a shared parent. Bind that parent at the same absolute container path with the backend run-argument environment variable, for example TAFFISH_DOCKER_RUN_ARGS or TAFFISH_PODMAN_RUN_ARGS. The default wrapper bind covers its working directory, while CWL staging can place inputs outside it. String paths to writable destinations must also be visible and writable in the container.",
      "baseCommand": [
        "taf-boltz",
        "boltz",
        "predict"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read this command's help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the options accepted by this entry and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "data_file",
          "label": "Input record file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one YAML or deprecated FASTA record description.\nValue: A .yaml/.yml or .fa/.fas/.fasta file. YAML identifies chains and molecules, with optional local resources and properties.\nIf omitted: Use data_directory instead. A prediction requires exactly one input source.\nConditions: Protein MSAs must be available, explicitly empty, or generated online. Each record name comes from its file stem.\nExample: Use \"toy.yaml\" in the documented predict task."
        },
        {
          "id": "data_directory",
          "label": "Flat batch directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read all immediate input files as independent records.\nValue: A directory containing only supported YAML/FASTA files. Each file stem must identify a distinct record.\nIf omitted: Use data_file instead.\nConditions: Nested directories and unrelated files cause a batch error. Avoid repeated stems such as sample.yaml and sample.fasta.\nExample: Use \"batch\" in the documented predict task."
        },
        {
          "id": "out_dir",
          "label": "Output parent",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--out_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Place processed inputs and predictions below this parent.\nValue: A writable directory path. The command appends boltz_results_<input-stem>.\nIf omitted: Use the current directory as the parent.\nConditions: Existing processed records are reused even with --override. Use a fresh parent when input contents change.\nExample: Use \"results\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_dir"
          }
        },
        {
          "id": "cache",
          "label": "Prepared model cache",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--cache",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read model checkpoints and the chemical-component resources from this directory.\nValue: An existing directory containing the complete resource set selected by --model.\nIf omitted: The wrapper supplies BOLTZ_CACHE=/opt/boltz-cache. Its host discovery and mount rules are documented in the entry.\nConditions: The guarded command checks the standard resources even with custom checkpoints. Mounts made by host cache discovery are read-only.\nExample: Use \"model-cache\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cache"
          }
        },
        {
          "id": "checkpoint",
          "label": "Structure checkpoint",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 22,
            "prefix": "--checkpoint",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load an alternative structure-model checkpoint.\nValue: A trusted checkpoint file compatible with the selected architecture.\nIf omitted: Use boltz2_conf.ckpt or boltz1_conf.ckpt in the selected cache.\nConditions: The normal cache resources remain required. Checkpoints must match the selected model.\nExample: Use \"structure.ckpt\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--checkpoint"
          }
        },
        {
          "id": "devices",
          "label": "Device count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--devices"
          },
          "doc": "Purpose: Select the number of accelerator devices used for prediction.\nValue: An integer device count.\nIf omitted: Request 1 device.\nConditions: The runtime must supply the devices. For multiple devices, the code reduces the count to the number of remaining inputs, with a minimum of one.\nExample: Use 1 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--devices"
          }
        },
        {
          "id": "accelerator",
          "label": "Compute accelerator",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--accelerator",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the execution device family.\nValue: gpu, cpu or tpu.\nIf omitted: The upstream default is gpu. The packaged guard selects cpu on Linux/arm64.\nConditions: The arm64 image supports CPU execution and rejects explicit gpu/tpu. The guard adds --no_kernels for cpu/tpu.\nExample: Use \"cpu\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--accelerator"
          }
        },
        {
          "id": "recycling_steps",
          "label": "Recycling count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--recycling_steps"
          },
          "doc": "Purpose: Set the number of iterative structure-refinement recycles.\nValue: An integer recycle count.\nIf omitted: Use 3.\nConditions: The selected checkpoint and available memory must support the requested workload.\nExample: Use 3 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recycling_steps"
          }
        },
        {
          "id": "sampling_steps",
          "label": "Structure sampling steps",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--sampling_steps"
          },
          "doc": "Purpose: Set the diffusion steps used per structure sample.\nValue: An integer step count.\nIf omitted: Use 200.\nConditions: This changes computational cost and inference behaviour.\nExample: Use 200 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sampling_steps"
          }
        },
        {
          "id": "diffusion_samples",
          "label": "Structure sample count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--diffusion_samples"
          },
          "doc": "Purpose: Generate multiple structure samples for each input record.\nValue: An integer sample count.\nIf omitted: Use 1.\nConditions: Models are written with confidence-ranked suffixes starting at model_0.\nExample: Use 1 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--diffusion_samples"
          }
        },
        {
          "id": "max_parallel_samples",
          "label": "Parallel structure samples",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--max_parallel_samples"
          },
          "doc": "Purpose: Limit the number of diffusion samples processed together.\nValue: An integer sample limit.\nIf omitted: Use 5 in the installed Click parser.\nConditions: Memory usage grows with parallel work. The help text says None, but the actual CLI default is 5.\nExample: Use 2 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_parallel_samples"
          }
        },
        {
          "id": "step_scale",
          "label": "Diffusion step scale",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--step_scale"
          },
          "doc": "Purpose: Set the diffusion-process step scale.\nValue: A floating-point scale.\nIf omitted: Use 1.5 for Boltz-2 or 1.638 for Boltz-1.\nConditions: The value is passed to the model diffusion configuration. The examples are illustrative values.\nExample: Use 1.5 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--step_scale"
          }
        },
        {
          "id": "write_full_pae",
          "label": "Save pairwise alignment errors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--write_full_pae"
          },
          "doc": "Purpose: Request the full predicted aligned-error array.\nValue: A switch taking no value.\nIf omitted: The CLI leaves this switch false.\nConditions: The help text says True. The Click declaration and function default are false.\nExample: Use true in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write_full_pae"
          }
        },
        {
          "id": "write_full_pde",
          "label": "Save pairwise distance errors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--write_full_pde"
          },
          "doc": "Purpose: Request the full predicted distance-error array.\nValue: A switch taking no value.\nIf omitted: Leave this switch false.\nConditions: An NPZ is written for a model when its prediction contains a pde array.\nExample: Use true in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write_full_pde"
          }
        },
        {
          "id": "output_format",
          "label": "Structure format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--output_format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the coordinate serialization format.\nValue: mmcif for a .cif file or pdb for a .pdb file.\nIf omitted: Use mmcif.\nConditions: The selected file is written below predictions/<record-id>/.\nExample: Use \"mmcif\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_format"
          }
        },
        {
          "id": "num_workers",
          "label": "Data-loader workers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--num_workers"
          },
          "doc": "Purpose: Set the number of worker processes used to load inference data.\nValue: An integer worker count.\nIf omitted: Use 2.\nConditions: Zero keeps loading in the main process.\nExample: Use 0 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_workers"
          }
        },
        {
          "id": "override",
          "label": "Replace existing predictions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--override"
          },
          "doc": "Purpose: Include inputs whose prediction directories or affinity files already exist.\nValue: A switch taking no value.\nIf omitted: Skip existing structure prediction directories and existing affinity files.\nConditions: Cached processed records are still reused. Use a fresh output parent after modifying the input content.\nExample: Use true in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--override"
          }
        },
        {
          "id": "seed",
          "label": "Random seed",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--seed"
          },
          "doc": "Purpose: Seed the random generators before inference.\nValue: An integer seed.\nIf omitted: Leave the generators unseeded by this CLI.\nConditions: A seed alone does not guarantee identical results across devices or software environments.\nExample: Use 1 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--seed"
          }
        },
        {
          "id": "use_msa_server",
          "label": "Generate missing alignments online",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--use_msa_server"
          },
          "doc": "Purpose: Call the configured MMseqs2 service when protein chains need an MSA.\nValue: A switch taking no value.\nIf omitted: Require local MSAs or explicit msa: empty for protein chains.\nConditions: This mode needs network access and may send sequences to the configured service. The catalog's checks exercise its argument binding offline.\nExample: Use true in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use_msa_server"
          }
        },
        {
          "id": "msa_server_url",
          "label": "MSA service URL",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--msa_server_url",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the remote service for missing protein alignments.\nValue: A service base URL.\nIf omitted: Use https://api.colabfold.com.\nConditions: Only used when --use_msa_server is enabled. The illustrative endpoint must be replaced by an actual service for execution.\nExample: Use \"https://msa.example.org\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--msa_server_url"
          }
        },
        {
          "id": "msa_pairing_strategy",
          "label": "MSA pairing strategy",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--msa_pairing_strategy",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the pairing strategy sent to the MSA service.\nValue: greedy or complete as documented by this release.\nIf omitted: Use greedy.\nConditions: The upstream CLI accepts a string. This field is relevant when server-generated alignments need pairing.\nExample: Use \"greedy\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--msa_pairing_strategy"
          }
        },
        {
          "id": "msa_server_username",
          "label": "MSA service username",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--msa_server_username",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply the user name for HTTP basic authentication.\nValue: A username string.\nIf omitted: Read BOLTZ_MSA_USERNAME when the MSA server is enabled.\nConditions: Basic authentication also needs the matching password. Host pass-through is implemented for Docker/Podman.\nExample: Use \"demo-user\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--msa_server_username"
          }
        },
        {
          "id": "msa_server_password",
          "label": "MSA service password",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--msa_server_password",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply the password for HTTP basic authentication.\nValue: A password string. The example is a fictitious placeholder.\nIf omitted: Read BOLTZ_MSA_PASSWORD when the MSA server is enabled.\nConditions: Prefer the environment variable for real credentials because command arguments and job files may be logged.\nExample: Use \"demo-password\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--msa_server_password"
          }
        },
        {
          "id": "api_key_header",
          "label": "API-key header name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--api_key_header",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the HTTP header used for API-key authentication.\nValue: A header name.\nIf omitted: The CLI value is unset. The request helper uses X-API-Key when an API-key value is supplied without a name.\nConditions: Only relevant to server-generated MSAs with API-key authentication.\nExample: Use \"X-API-Key\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--api_key_header"
          }
        },
        {
          "id": "api_key_value",
          "label": "MSA service API key",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--api_key_value",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply the API-key value for the remote alignment service.\nValue: A key string. The example is a fictitious placeholder.\nIf omitted: Read MSA_API_KEY_VALUE when the MSA server is enabled.\nConditions: Prefer the environment variable for real keys. The input processor rejects combining an API key with both basic-auth credentials, even when the key is an empty string.\nExample: Use \"demo-key\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--api_key_value"
          }
        },
        {
          "id": "use_potentials",
          "label": "Apply inference potentials",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--use_potentials"
          },
          "doc": "Purpose: Apply inference-time physical potentials during structure prediction.\nValue: A switch taking no value.\nIf omitted: Leave this switch false.\nConditions: This is a Boltz model inference setting. The affinity stage sets its own steering configuration.\nExample: Use true in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use_potentials"
          }
        },
        {
          "id": "model",
          "label": "Model generation",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "--model",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the structure-model family.\nValue: boltz2 for the current architecture or boltz1 for the earlier architecture.\nIf omitted: Use boltz2.\nConditions: Prepare the matching cache. Boltz-1 does not support method conditioning or the YAML affinity property.\nExample: Use \"boltz2\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model"
          }
        },
        {
          "id": "method",
          "label": "Experimental-method conditioning",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--method",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override the method conditioning passed to the Boltz-2 input module.\nValue: A method name from this release: md, x-ray diffraction, electron microscopy, solution nmr, solid-state nmr, neutron diffraction, electron crystallography, fiber diffraction, powder diffraction, infrared spectroscopy, fluorescence transfer, epr, theoretical model, solution scattering, other, afdb, boltz-1, future1, future2, future3, future4, future5.\nIf omitted: Leave method conditioning unset.\nConditions: Only supported with boltz2. Method names are checked after conversion to lower case.\nExample: Use \"other\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--method"
          }
        },
        {
          "id": "preprocessing_threads",
          "label": "Preprocessing workers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--preprocessing-threads"
          },
          "doc": "Purpose: Set the maximum worker count used when preparing multiple inputs.\nValue: An integer worker count.\nIf omitted: Use multiprocessing.cpu_count(), limited to the number of inputs.\nConditions: The help text says 1. The installed CLI computes the default from the runtime CPU count.\nExample: Use 1 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--preprocessing-threads"
          }
        },
        {
          "id": "affinity_mw_correction",
          "label": "Apply affinity mass correction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "--affinity_mw_correction"
          },
          "doc": "Purpose: Enable the model's molecular-weight correction for the affinity value.\nValue: A switch taking no value.\nIf omitted: Leave this switch false.\nConditions: Used only for inputs requesting the Boltz-2 affinity property.\nExample: Use true in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--affinity_mw_correction"
          }
        },
        {
          "id": "sampling_steps_affinity",
          "label": "Affinity sampling steps",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--sampling_steps_affinity"
          },
          "doc": "Purpose: Set diffusion steps in the affinity inference stage.\nValue: An integer step count.\nIf omitted: Use 200.\nConditions: Used only when a valid Boltz-2 affinity property is present.\nExample: Use 200 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sampling_steps_affinity"
          }
        },
        {
          "id": "diffusion_samples_affinity",
          "label": "Affinity sample count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "--diffusion_samples_affinity"
          },
          "doc": "Purpose: Set diffusion samples for the affinity inference stage.\nValue: An integer sample count.\nIf omitted: Use 5 in the actual CLI.\nConditions: The Python callback signature has a different default. The Click parser supplies 5.\nExample: Use 5 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--diffusion_samples_affinity"
          }
        },
        {
          "id": "affinity_checkpoint",
          "label": "Affinity checkpoint",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 50,
            "prefix": "--affinity_checkpoint",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load an alternative affinity-model checkpoint.\nValue: A trusted Boltz-2 affinity checkpoint file.\nIf omitted: Use boltz2_aff.ckpt in the selected cache.\nConditions: Only affects requested affinity inference. The guard still verifies the standard cache resources.\nExample: Use \"affinity.ckpt\" in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--affinity_checkpoint"
          }
        },
        {
          "id": "max_msa_seqs",
          "label": "MSA preprocessing limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--max_msa_seqs"
          },
          "doc": "Purpose: Limit the number of alignment sequences retained by the MSA parsers.\nValue: An integer sequence count.\nIf omitted: Use 8192.\nConditions: This limit applies while processing A3M or CSV inputs.\nExample: Use 8192 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_msa_seqs"
          }
        },
        {
          "id": "subsample_msa",
          "label": "Subsample model alignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 52,
            "prefix": "--subsample_msa"
          },
          "doc": "Purpose: Enable MSA subsampling in the model's MSA module.\nValue: A switch taking no value.\nIf omitted: The installed Click parser leaves this false.\nConditions: The help says True and the callback has a true default, but the CLI supplies false.\nExample: Use true in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--subsample_msa"
          }
        },
        {
          "id": "num_subsampled_msa",
          "label": "MSA subsample size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "--num_subsampled_msa"
          },
          "doc": "Purpose: Select the alignment count used by model subsampling.\nValue: An integer sequence count.\nIf omitted: Use 1024.\nConditions: Relevant when --subsample_msa is enabled.\nExample: Use 1024 in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_subsampled_msa"
          }
        },
        {
          "id": "no_kernels",
          "label": "Disable specialized kernels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--no_kernels"
          },
          "doc": "Purpose: Use the model execution path without the specialized GPU kernels.\nValue: A switch taking no value.\nIf omitted: The upstream CLI leaves this false. The packaged guard adds it for cpu/tpu.\nConditions: Linux/arm64 selects CPU automatically in the guarded entry.\nExample: Use true in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_kernels"
          }
        },
        {
          "id": "write_embeddings",
          "label": "Save model embeddings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "--write_embeddings"
          },
          "doc": "Purpose: Write the s and z embeddings returned by structure inference.\nValue: A switch taking no value.\nIf omitted: Leave this switch false.\nConditions: The writer saves embeddings_<record-id>.npz when embeddings are present.\nExample: Use true in the documented predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write_embeddings"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "prediction_directories",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Collected prediction directories",
          "doc": "Collect every boltz_results_* directory at the CWL working-directory root or in one immediate subdirectory. This covers the documented results and batch-results parents. Use a clean CWL working directory, keep the output parent free of the boltz_results_ prefix, and avoid duplicate result basenames across parents: standard CWL export can merge such directories. These broad matches are not an inventory of successful current inputs. Compare the selected parent and current input IDs with the exported tree. Deeper, hidden and external output parents require a persistent mounted destination and separate retrieval.",
          "outputBinding": {
            "glob": [
              "boltz_results_*/",
              "*/boltz_results_*/"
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
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Directory collection matches all boltz_results_* names at the root and one immediate subdirectory, including old directories. Use a clean workspace and distinct result basenames; an output parent with that prefix also matches. Deeper, hidden or external destinations must be persistent, writable and mounted. Standard error remains in the runner log."
        ],
        "basis": "The fixed tag, installed upstream 2.2.1 source and the named package help define this entry."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py"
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
                "input": "data_file"
              },
              {
                "input": "data_directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "cache"
              },
              {
                "input": "checkpoint"
              },
              {
                "input": "devices"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "recycling_steps"
              },
              {
                "input": "sampling_steps"
              },
              {
                "input": "diffusion_samples"
              },
              {
                "input": "max_parallel_samples"
              },
              {
                "input": "step_scale"
              },
              {
                "input": "write_full_pae"
              },
              {
                "input": "write_full_pde"
              },
              {
                "input": "output_format"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "override"
              },
              {
                "input": "seed"
              },
              {
                "input": "use_msa_server"
              },
              {
                "input": "msa_server_url"
              },
              {
                "input": "msa_pairing_strategy"
              },
              {
                "input": "msa_server_username"
              },
              {
                "input": "msa_server_password"
              },
              {
                "input": "api_key_header"
              },
              {
                "input": "api_key_value"
              },
              {
                "input": "use_potentials"
              },
              {
                "input": "model"
              },
              {
                "input": "method"
              },
              {
                "input": "preprocessing_threads"
              },
              {
                "input": "affinity_mw_correction"
              },
              {
                "input": "sampling_steps_affinity"
              },
              {
                "input": "diffusion_samples_affinity"
              },
              {
                "input": "affinity_checkpoint"
              },
              {
                "input": "max_msa_seqs"
              },
              {
                "input": "subsample_msa"
              },
              {
                "input": "num_subsampled_msa"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "write_embeddings"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-data-source",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_directory"
                      }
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
                          "input": "data_file"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "data_directory"
                        }
                      }
                    ]
                  }
                }
              ]
            },
            "doc": "Supply one input file or one flat input directory for prediction.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "help"
                }
              }
            }
          },
          {
            "key": "choice-model",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "boltz1"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "boltz2"
                }
              ]
            },
            "doc": "Choose a value accepted by the release's CLI.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "model"
                  }
                }
              ]
            }
          },
          {
            "key": "choice-accelerator",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "accelerator"
                  },
                  "value": "gpu"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "accelerator"
                  },
                  "value": "cpu"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "accelerator"
                  },
                  "value": "tpu"
                }
              ]
            },
            "doc": "Choose a value accepted by the release's CLI.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "accelerator"
                  }
                }
              ]
            }
          },
          {
            "key": "choice-output_format",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "pdb"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "mmcif"
                }
              ]
            },
            "doc": "Choose a value accepted by the release's CLI.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "output_format"
                  }
                }
              ]
            }
          },
          {
            "key": "method-requires-boltz2",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "model"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "boltz2"
                }
              ]
            },
            "doc": "Method conditioning is supported with Boltz-2.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "method"
                  }
                }
              ]
            }
          },
          {
            "key": "exclusive-authentication",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "api_key_value"
                }
              }
            },
            "doc": "The input processor accepts basic authentication or an API key. Supplying both is rejected.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "msa_server_username"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "msa_server_username"
                      },
                      "value": ""
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "msa_server_password"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "msa_server_password"
                      },
                      "value": ""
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
            "label": "Read this command's help",
            "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
            "kind": "query",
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
                "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "yaml-file",
            "label": "Predict from a YAML file",
            "doc": "Provide a YAML file with distinct chain identifiers and valid molecule definitions. The neutral example uses the release's small protein/DNA fixture with msa: empty. Prepare the full Boltz-2 cache first. The result directory is results/boltz_results_toy/.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "cache"
              },
              {
                "input": "checkpoint"
              },
              {
                "input": "devices"
              },
              {
                "input": "recycling_steps"
              },
              {
                "input": "sampling_steps"
              },
              {
                "input": "diffusion_samples"
              },
              {
                "input": "max_parallel_samples"
              },
              {
                "input": "step_scale"
              },
              {
                "input": "write_full_pae"
              },
              {
                "input": "write_full_pde"
              },
              {
                "input": "output_format"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "override"
              },
              {
                "input": "seed"
              },
              {
                "input": "use_potentials"
              },
              {
                "input": "preprocessing_threads"
              },
              {
                "input": "max_msa_seqs"
              },
              {
                "input": "subsample_msa"
              },
              {
                "input": "num_subsampled_msa"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "write_embeddings"
              }
            ],
            "common": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a YAML file with distinct chain identifiers and valid molecule definitions. The neutral example uses the release's small protein/DNA fixture with msa: empty. Prepare the full Boltz-2 cache first. The result directory is results/boltz_results_toy/.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  }
                ]
              },
              {
                "key": "option-out_dir",
                "doc": "Exercise out_dir in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  }
                ]
              },
              {
                "key": "option-cache",
                "doc": "Exercise cache in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "cache"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "model-cache"
                    }
                  }
                ]
              },
              {
                "key": "option-checkpoint",
                "doc": "Exercise checkpoint in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "checkpoint"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.ckpt"
                    }
                  }
                ]
              },
              {
                "key": "option-devices",
                "doc": "Exercise devices in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "devices"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "option-accelerator",
                "doc": "Exercise accelerator in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  }
                ]
              },
              {
                "key": "option-recycling_steps",
                "doc": "Exercise recycling_steps in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "recycling_steps"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "option-sampling_steps",
                "doc": "Exercise sampling_steps in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "sampling_steps"
                    },
                    "value": 200
                  }
                ]
              },
              {
                "key": "option-diffusion_samples",
                "doc": "Exercise diffusion_samples in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "diffusion_samples"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "option-max_parallel_samples",
                "doc": "Exercise max_parallel_samples in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "max_parallel_samples"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "option-step_scale",
                "doc": "Exercise step_scale in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "step_scale"
                    },
                    "value": 1.5
                  }
                ]
              },
              {
                "key": "option-write_full_pae",
                "doc": "Exercise write_full_pae in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "write_full_pae"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-write_full_pde",
                "doc": "Exercise write_full_pde in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "write_full_pde"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-output_format",
                "doc": "Exercise output_format in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "mmcif"
                  }
                ]
              },
              {
                "key": "option-num_workers",
                "doc": "Exercise num_workers in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "num_workers"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "option-override",
                "doc": "Exercise override in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "override"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-seed",
                "doc": "Exercise seed in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "option-use_potentials",
                "doc": "Exercise use_potentials in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "use_potentials"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-preprocessing_threads",
                "doc": "Exercise preprocessing_threads in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "preprocessing_threads"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "option-max_msa_seqs",
                "doc": "Exercise max_msa_seqs in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "max_msa_seqs"
                    },
                    "value": 8192
                  }
                ]
              },
              {
                "key": "option-subsample_msa",
                "doc": "Exercise subsample_msa in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "subsample_msa"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-num_subsampled_msa",
                "doc": "Exercise num_subsampled_msa in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "num_subsampled_msa"
                    },
                    "value": 1024
                  }
                ]
              },
              {
                "key": "option-no_kernels",
                "doc": "Exercise no_kernels in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-write_embeddings",
                "doc": "Exercise write_embeddings in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "write_embeddings"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-yaml-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "flat-batch",
            "label": "Predict a directory of records",
            "doc": "Put only supported input files in batch/. Give each file a unique stem. Supply the prepared model cache. The output parent contains boltz_results_batch/ with per-record predictions and a shared processed manifest.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_directory"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "out_dir"
              }
            ],
            "common": [
              {
                "input": "data_directory"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "out_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Put only supported input files in batch/. Give each file a unique stem. Supply the prepared model cache. The output parent contains boltz_results_batch/ with per-record predictions and a shared processed manifest.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "batch-results"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-flat-batch",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_directory"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "legacy-fasta",
            "label": "Read a deprecated FASTA input",
            "doc": "Use a FASTA header CHAIN_ID|ENTITY_TYPE|MSA_PATH. Protein single-sequence input may use >A|protein|empty. YAML supports more features. The packaged cache must be ready.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              }
            ],
            "common": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a FASTA header CHAIN_ID|ENTITY_TYPE|MSA_PATH. Protein single-sequence input may use >A|protein|empty. YAML supports more features. The packaged cache must be ready.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-legacy-fasta",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "boltz1-file",
            "label": "Use the earlier model generation",
            "doc": "Use a basic protein YAML input and a complete Boltz-1 cache containing ccd.pkl and boltz1_conf.ckpt. Keep Boltz-2-specific properties out of this input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "model"
              }
            ],
            "common": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "model"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a basic protein YAML input and a complete Boltz-1 cache containing ccd.pkl and boltz1_conf.ckpt. Keep Boltz-2-specific properties out of this input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-boltz1-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "data_file"
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "model"
                      },
                      "value": "boltz1"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "affinity-file",
            "label": "Read a YAML affinity request",
            "doc": "Use a YAML file describing a protein and one ligand, with properties.affinity.binder identifying that ligand chain. The ligand limit is 128 atoms after the parser's hydrogen handling. The documented applicability is protein-small-molecule binding. The example is a synthetic protein with glycerol for input-format checking, and carries no measured binding claim. Prepare the complete Boltz-2 cache.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "model"
              },
              {
                "input": "affinity_mw_correction"
              },
              {
                "input": "sampling_steps_affinity"
              },
              {
                "input": "diffusion_samples_affinity"
              },
              {
                "input": "affinity_checkpoint"
              },
              {
                "input": "method"
              }
            ],
            "common": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "model"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a YAML file describing a protein and one ligand, with properties.affinity.binder identifying that ligand chain. The ligand limit is 128 atoms after the parser's hydrogen handling. The documented applicability is protein-small-molecule binding. The example is a synthetic protein with glycerol for input-format checking, and carries no measured binding claim. Prepare the complete Boltz-2 cache.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  }
                ]
              },
              {
                "key": "option-affinity_mw_correction",
                "doc": "Illustrate the affinity_mw_correction option for this property request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  },
                  {
                    "ref": {
                      "input": "affinity_mw_correction"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-sampling_steps_affinity",
                "doc": "Illustrate the sampling_steps_affinity option for this property request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  },
                  {
                    "ref": {
                      "input": "sampling_steps_affinity"
                    },
                    "value": 200
                  }
                ]
              },
              {
                "key": "option-diffusion_samples_affinity",
                "doc": "Illustrate the diffusion_samples_affinity option for this property request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  },
                  {
                    "ref": {
                      "input": "diffusion_samples_affinity"
                    },
                    "value": 5
                  }
                ]
              },
              {
                "key": "option-affinity_checkpoint",
                "doc": "Illustrate the affinity_checkpoint option for this property request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  },
                  {
                    "ref": {
                      "input": "affinity_checkpoint"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.ckpt"
                    }
                  }
                ]
              },
              {
                "key": "option-method",
                "doc": "Illustrate the method option for this property request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  },
                  {
                    "ref": {
                      "input": "method"
                    },
                    "value": "other"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-affinity-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "data_file"
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "model"
                      },
                      "value": "boltz2"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "affinity",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "remote-msa",
            "label": "Request missing alignments from a service",
            "doc": "The YAML contains protein chains whose MSA is omitted. Enable the server mode and use an authorized service. This operation requires network access. The local catalog tests validate its inputs and binding only.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "use_msa_server"
              },
              {
                "input": "msa_server_url"
              },
              {
                "input": "msa_pairing_strategy"
              },
              {
                "input": "msa_server_username"
              },
              {
                "input": "msa_server_password"
              },
              {
                "input": "api_key_header"
              },
              {
                "input": "api_key_value"
              }
            ],
            "common": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "use_msa_server"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The YAML contains protein chains whose MSA is omitted. Enable the server mode and use an authorized service. This operation requires network access. The local catalog tests validate its inputs and binding only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "server.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "use_msa_server"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "basic-authentication",
                "doc": "Illustrate service configuration with fictitious basic credentials.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "server.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "use_msa_server"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "msa_server_url"
                    },
                    "value": "https://msa.example.org"
                  },
                  {
                    "ref": {
                      "input": "msa_pairing_strategy"
                    },
                    "value": "greedy"
                  },
                  {
                    "ref": {
                      "input": "msa_server_username"
                    },
                    "value": "demo-user"
                  },
                  {
                    "ref": {
                      "input": "msa_server_password"
                    },
                    "value": "demo-password"
                  }
                ]
              },
              {
                "key": "api-key",
                "doc": "Illustrate alternative API-key authentication with a fictitious value.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "server.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "use_msa_server"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "api_key_header"
                    },
                    "value": "X-API-Key"
                  },
                  {
                    "ref": {
                      "input": "api_key_value"
                    },
                    "value": "demo-key"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-remote-msa",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "data_file"
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "use_msa_server"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "predictions",
            "label": "Prediction tree",
            "doc": "After success, inspect <out_dir>/boltz_results_<input-stem>/predictions/<record-id>/ for <record-id>_model_<rank>.cif or .pdb, confidence_<record-id>_model_<rank>.json and plddt_<record-id>_model_<rank>.npz. Ranks start at 0 in decreasing confidence order. PAE/PDE NPZ arrays depend on the respective switches and available predictions. The processed/manifest.json is rebuilt from all record JSON files present in processed/records, including retained records from earlier runs. Individual parse errors may be printed and skipped. For a reused output tree, compare the current input IDs, processing log and each expected product. Old or renamed inputs and their outputs can remain. A same-name prediction directory, even when empty, causes structure prediction to be skipped without --override. A fresh output parent gives a clean per-run result inventory.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/data/write/writer.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/docs/prediction.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/independent-full/collection-02/result.json"
            ]
          },
          {
            "key": "affinity",
            "label": "Affinity record",
            "doc": "For a valid Boltz-2 affinity request, predictions/<record-id>/affinity_<record-id>.json contains the model's affinity value and binding-probability fields. The value uses log10(IC50 in micromolar), and the probability field is between 0 and 1. Read both with the original YAML and processed record. These are model estimates.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/data/write/writer.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/docs/prediction.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/independent-full/collection-02/result.json"
            ]
          },
          {
            "key": "resources",
            "label": "Resource access",
            "doc": "The selected cache must contain the model checkpoint and chemical-component files. File staging and container mounts must expose all referenced resources.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Rules check input selection, CLI choices and model/method compatibility. They do not open YAML/FASTA contents, confirm checkpoint compatibility, inspect device availability or infer scientific validity."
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
      "id": "#upstream-predict",
      "class": "CommandLineTool",
      "label": "Predict with boltz-upstream",
      "doc": "Predict structures from a single YAML/FASTA file or a flat directory of input files. This entry calls the upstream CLI directly. Prepare a complete cache before running it because the upstream downloader may fetch missing files. YAML protein chains need a local A3M/CSV alignment or msa: empty for an offline single-sequence example. Ligand, template and other referenced input paths must remain available inside the container. CWL stages only declared File/Directory inputs. Relative paths inside YAML are resolved by the application from its working directory, so use a shared mounted absolute path for companion files or a self-contained input. The host wrapper discovers caches through TAFFISH_BOLTZ_DATA_PATH and its documented personal/system locations, mounting them read-only at /opt/boltz-cache. Runtime environment variables are described in the package help. Model weights and chemical-component resources are external. Model inference, GPU operation and remote MSA generation are outside this local test evidence. When running this entry through CWL, place staged File/Directory paths and their resolved source paths under a shared parent. Bind that parent at the same absolute container path with the backend run-argument environment variable, for example TAFFISH_DOCKER_RUN_ARGS or TAFFISH_PODMAN_RUN_ARGS. The default wrapper bind covers its working directory, while CWL staging can place inputs outside it. String paths to writable destinations must also be visible and writable in the container.",
      "baseCommand": [
        "taf-boltz",
        "boltz-upstream",
        "predict"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read this command's help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the options accepted by this entry and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "data_file",
          "label": "Input record file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one YAML or deprecated FASTA record description.\nValue: A .yaml/.yml or .fa/.fas/.fasta file. YAML identifies chains and molecules, with optional local resources and properties.\nIf omitted: Use data_directory instead. A prediction requires exactly one input source.\nConditions: Protein MSAs must be available, explicitly empty, or generated online. Each record name comes from its file stem.\nExample: Use \"toy.yaml\" in the documented upstream-predict task."
        },
        {
          "id": "data_directory",
          "label": "Flat batch directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read all immediate input files as independent records.\nValue: A directory containing only supported YAML/FASTA files. Each file stem must identify a distinct record.\nIf omitted: Use data_file instead.\nConditions: Nested directories and unrelated files cause a batch error. Avoid repeated stems such as sample.yaml and sample.fasta.\nExample: Use \"batch\" in the documented upstream-predict task."
        },
        {
          "id": "out_dir",
          "label": "Output parent",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--out_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Place processed inputs and predictions below this parent.\nValue: A writable directory path. The command appends boltz_results_<input-stem>.\nIf omitted: Use the current directory as the parent.\nConditions: Existing processed records are reused even with --override. Use a fresh parent when input contents change.\nExample: Use \"results\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_dir"
          }
        },
        {
          "id": "cache",
          "label": "Prepared model cache",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--cache",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read model checkpoints and the chemical-component resources from this directory.\nValue: An existing directory containing the complete resource set selected by --model.\nIf omitted: Use BOLTZ_CACHE from the package environment, otherwise ~/.boltz.\nConditions: The directory must be accessible. Upstream may attempt downloads when its expected files are absent.\nExample: Use \"model-cache\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cache"
          }
        },
        {
          "id": "checkpoint",
          "label": "Structure checkpoint",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 22,
            "prefix": "--checkpoint",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load an alternative structure-model checkpoint.\nValue: A trusted checkpoint file compatible with the selected architecture.\nIf omitted: Use boltz2_conf.ckpt or boltz1_conf.ckpt in the selected cache.\nConditions: The normal cache resources remain required. Checkpoints must match the selected model.\nExample: Use \"structure.ckpt\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--checkpoint"
          }
        },
        {
          "id": "devices",
          "label": "Device count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--devices"
          },
          "doc": "Purpose: Select the number of accelerator devices used for prediction.\nValue: An integer device count.\nIf omitted: Request 1 device.\nConditions: The runtime must supply the devices. For multiple devices, the code reduces the count to the number of remaining inputs, with a minimum of one.\nExample: Use 1 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--devices"
          }
        },
        {
          "id": "accelerator",
          "label": "Compute accelerator",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--accelerator",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the execution device family.\nValue: gpu, cpu or tpu.\nIf omitted: Use gpu.\nConditions: The selected runtime must support the requested device. The arm64 image provides a CPU runtime.\nExample: Use \"cpu\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--accelerator"
          }
        },
        {
          "id": "recycling_steps",
          "label": "Recycling count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--recycling_steps"
          },
          "doc": "Purpose: Set the number of iterative structure-refinement recycles.\nValue: An integer recycle count.\nIf omitted: Use 3.\nConditions: The selected checkpoint and available memory must support the requested workload.\nExample: Use 3 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recycling_steps"
          }
        },
        {
          "id": "sampling_steps",
          "label": "Structure sampling steps",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--sampling_steps"
          },
          "doc": "Purpose: Set the diffusion steps used per structure sample.\nValue: An integer step count.\nIf omitted: Use 200.\nConditions: This changes computational cost and inference behaviour.\nExample: Use 200 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sampling_steps"
          }
        },
        {
          "id": "diffusion_samples",
          "label": "Structure sample count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--diffusion_samples"
          },
          "doc": "Purpose: Generate multiple structure samples for each input record.\nValue: An integer sample count.\nIf omitted: Use 1.\nConditions: Models are written with confidence-ranked suffixes starting at model_0.\nExample: Use 1 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--diffusion_samples"
          }
        },
        {
          "id": "max_parallel_samples",
          "label": "Parallel structure samples",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--max_parallel_samples"
          },
          "doc": "Purpose: Limit the number of diffusion samples processed together.\nValue: An integer sample limit.\nIf omitted: Use 5 in the installed Click parser.\nConditions: Memory usage grows with parallel work. The help text says None, but the actual CLI default is 5.\nExample: Use 2 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_parallel_samples"
          }
        },
        {
          "id": "step_scale",
          "label": "Diffusion step scale",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--step_scale"
          },
          "doc": "Purpose: Set the diffusion-process step scale.\nValue: A floating-point scale.\nIf omitted: Use 1.5 for Boltz-2 or 1.638 for Boltz-1.\nConditions: The value is passed to the model diffusion configuration. The examples are illustrative values.\nExample: Use 1.5 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--step_scale"
          }
        },
        {
          "id": "write_full_pae",
          "label": "Save pairwise alignment errors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--write_full_pae"
          },
          "doc": "Purpose: Request the full predicted aligned-error array.\nValue: A switch taking no value.\nIf omitted: The CLI leaves this switch false.\nConditions: The help text says True. The Click declaration and function default are false.\nExample: Use true in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write_full_pae"
          }
        },
        {
          "id": "write_full_pde",
          "label": "Save pairwise distance errors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--write_full_pde"
          },
          "doc": "Purpose: Request the full predicted distance-error array.\nValue: A switch taking no value.\nIf omitted: Leave this switch false.\nConditions: An NPZ is written for a model when its prediction contains a pde array.\nExample: Use true in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write_full_pde"
          }
        },
        {
          "id": "output_format",
          "label": "Structure format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--output_format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the coordinate serialization format.\nValue: mmcif for a .cif file or pdb for a .pdb file.\nIf omitted: Use mmcif.\nConditions: The selected file is written below predictions/<record-id>/.\nExample: Use \"mmcif\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_format"
          }
        },
        {
          "id": "num_workers",
          "label": "Data-loader workers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--num_workers"
          },
          "doc": "Purpose: Set the number of worker processes used to load inference data.\nValue: An integer worker count.\nIf omitted: Use 2.\nConditions: Zero keeps loading in the main process.\nExample: Use 0 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_workers"
          }
        },
        {
          "id": "override",
          "label": "Replace existing predictions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--override"
          },
          "doc": "Purpose: Include inputs whose prediction directories or affinity files already exist.\nValue: A switch taking no value.\nIf omitted: Skip existing structure prediction directories and existing affinity files.\nConditions: Cached processed records are still reused. Use a fresh output parent after modifying the input content.\nExample: Use true in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--override"
          }
        },
        {
          "id": "seed",
          "label": "Random seed",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--seed"
          },
          "doc": "Purpose: Seed the random generators before inference.\nValue: An integer seed.\nIf omitted: Leave the generators unseeded by this CLI.\nConditions: A seed alone does not guarantee identical results across devices or software environments.\nExample: Use 1 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--seed"
          }
        },
        {
          "id": "use_msa_server",
          "label": "Generate missing alignments online",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--use_msa_server"
          },
          "doc": "Purpose: Call the configured MMseqs2 service when protein chains need an MSA.\nValue: A switch taking no value.\nIf omitted: Require local MSAs or explicit msa: empty for protein chains.\nConditions: This mode needs network access and may send sequences to the configured service. The catalog's checks exercise its argument binding offline.\nExample: Use true in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use_msa_server"
          }
        },
        {
          "id": "msa_server_url",
          "label": "MSA service URL",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--msa_server_url",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the remote service for missing protein alignments.\nValue: A service base URL.\nIf omitted: Use https://api.colabfold.com.\nConditions: Only used when --use_msa_server is enabled. The illustrative endpoint must be replaced by an actual service for execution.\nExample: Use \"https://msa.example.org\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--msa_server_url"
          }
        },
        {
          "id": "msa_pairing_strategy",
          "label": "MSA pairing strategy",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--msa_pairing_strategy",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the pairing strategy sent to the MSA service.\nValue: greedy or complete as documented by this release.\nIf omitted: Use greedy.\nConditions: The upstream CLI accepts a string. This field is relevant when server-generated alignments need pairing.\nExample: Use \"greedy\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--msa_pairing_strategy"
          }
        },
        {
          "id": "msa_server_username",
          "label": "MSA service username",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--msa_server_username",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply the user name for HTTP basic authentication.\nValue: A username string.\nIf omitted: Read BOLTZ_MSA_USERNAME when the MSA server is enabled.\nConditions: Basic authentication also needs the matching password. Host pass-through is implemented for Docker/Podman.\nExample: Use \"demo-user\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--msa_server_username"
          }
        },
        {
          "id": "msa_server_password",
          "label": "MSA service password",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--msa_server_password",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply the password for HTTP basic authentication.\nValue: A password string. The example is a fictitious placeholder.\nIf omitted: Read BOLTZ_MSA_PASSWORD when the MSA server is enabled.\nConditions: Prefer the environment variable for real credentials because command arguments and job files may be logged.\nExample: Use \"demo-password\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--msa_server_password"
          }
        },
        {
          "id": "api_key_header",
          "label": "API-key header name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--api_key_header",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the HTTP header used for API-key authentication.\nValue: A header name.\nIf omitted: The CLI value is unset. The request helper uses X-API-Key when an API-key value is supplied without a name.\nConditions: Only relevant to server-generated MSAs with API-key authentication.\nExample: Use \"X-API-Key\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--api_key_header"
          }
        },
        {
          "id": "api_key_value",
          "label": "MSA service API key",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--api_key_value",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply the API-key value for the remote alignment service.\nValue: A key string. The example is a fictitious placeholder.\nIf omitted: Read MSA_API_KEY_VALUE when the MSA server is enabled.\nConditions: Prefer the environment variable for real keys. The input processor rejects combining an API key with both basic-auth credentials, even when the key is an empty string.\nExample: Use \"demo-key\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--api_key_value"
          }
        },
        {
          "id": "use_potentials",
          "label": "Apply inference potentials",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--use_potentials"
          },
          "doc": "Purpose: Apply inference-time physical potentials during structure prediction.\nValue: A switch taking no value.\nIf omitted: Leave this switch false.\nConditions: This is a Boltz model inference setting. The affinity stage sets its own steering configuration.\nExample: Use true in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use_potentials"
          }
        },
        {
          "id": "model",
          "label": "Model generation",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "--model",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the structure-model family.\nValue: boltz2 for the current architecture or boltz1 for the earlier architecture.\nIf omitted: Use boltz2.\nConditions: Prepare the matching cache. Boltz-1 does not support method conditioning or the YAML affinity property.\nExample: Use \"boltz2\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model"
          }
        },
        {
          "id": "method",
          "label": "Experimental-method conditioning",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--method",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override the method conditioning passed to the Boltz-2 input module.\nValue: A method name from this release: md, x-ray diffraction, electron microscopy, solution nmr, solid-state nmr, neutron diffraction, electron crystallography, fiber diffraction, powder diffraction, infrared spectroscopy, fluorescence transfer, epr, theoretical model, solution scattering, other, afdb, boltz-1, future1, future2, future3, future4, future5.\nIf omitted: Leave method conditioning unset.\nConditions: Only supported with boltz2. Method names are checked after conversion to lower case.\nExample: Use \"other\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--method"
          }
        },
        {
          "id": "preprocessing_threads",
          "label": "Preprocessing workers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--preprocessing-threads"
          },
          "doc": "Purpose: Set the maximum worker count used when preparing multiple inputs.\nValue: An integer worker count.\nIf omitted: Use multiprocessing.cpu_count(), limited to the number of inputs.\nConditions: The help text says 1. The installed CLI computes the default from the runtime CPU count.\nExample: Use 1 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--preprocessing-threads"
          }
        },
        {
          "id": "affinity_mw_correction",
          "label": "Apply affinity mass correction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "--affinity_mw_correction"
          },
          "doc": "Purpose: Enable the model's molecular-weight correction for the affinity value.\nValue: A switch taking no value.\nIf omitted: Leave this switch false.\nConditions: Used only for inputs requesting the Boltz-2 affinity property.\nExample: Use true in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--affinity_mw_correction"
          }
        },
        {
          "id": "sampling_steps_affinity",
          "label": "Affinity sampling steps",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--sampling_steps_affinity"
          },
          "doc": "Purpose: Set diffusion steps in the affinity inference stage.\nValue: An integer step count.\nIf omitted: Use 200.\nConditions: Used only when a valid Boltz-2 affinity property is present.\nExample: Use 200 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sampling_steps_affinity"
          }
        },
        {
          "id": "diffusion_samples_affinity",
          "label": "Affinity sample count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "--diffusion_samples_affinity"
          },
          "doc": "Purpose: Set diffusion samples for the affinity inference stage.\nValue: An integer sample count.\nIf omitted: Use 5 in the actual CLI.\nConditions: The Python callback signature has a different default. The Click parser supplies 5.\nExample: Use 5 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--diffusion_samples_affinity"
          }
        },
        {
          "id": "affinity_checkpoint",
          "label": "Affinity checkpoint",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 50,
            "prefix": "--affinity_checkpoint",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load an alternative affinity-model checkpoint.\nValue: A trusted Boltz-2 affinity checkpoint file.\nIf omitted: Use boltz2_aff.ckpt in the selected cache.\nConditions: Only affects requested affinity inference. The guard still verifies the standard cache resources.\nExample: Use \"affinity.ckpt\" in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--affinity_checkpoint"
          }
        },
        {
          "id": "max_msa_seqs",
          "label": "MSA preprocessing limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--max_msa_seqs"
          },
          "doc": "Purpose: Limit the number of alignment sequences retained by the MSA parsers.\nValue: An integer sequence count.\nIf omitted: Use 8192.\nConditions: This limit applies while processing A3M or CSV inputs.\nExample: Use 8192 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_msa_seqs"
          }
        },
        {
          "id": "subsample_msa",
          "label": "Subsample model alignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 52,
            "prefix": "--subsample_msa"
          },
          "doc": "Purpose: Enable MSA subsampling in the model's MSA module.\nValue: A switch taking no value.\nIf omitted: The installed Click parser leaves this false.\nConditions: The help says True and the callback has a true default, but the CLI supplies false.\nExample: Use true in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--subsample_msa"
          }
        },
        {
          "id": "num_subsampled_msa",
          "label": "MSA subsample size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "--num_subsampled_msa"
          },
          "doc": "Purpose: Select the alignment count used by model subsampling.\nValue: An integer sequence count.\nIf omitted: Use 1024.\nConditions: Relevant when --subsample_msa is enabled.\nExample: Use 1024 in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_subsampled_msa"
          }
        },
        {
          "id": "no_kernels",
          "label": "Disable specialized kernels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--no_kernels"
          },
          "doc": "Purpose: Use the model execution path without the specialized GPU kernels.\nValue: A switch taking no value.\nIf omitted: Leave this switch false.\nConditions: Select it explicitly for CPU inference through this unguarded entry.\nExample: Use true in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_kernels"
          }
        },
        {
          "id": "write_embeddings",
          "label": "Save model embeddings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "--write_embeddings"
          },
          "doc": "Purpose: Write the s and z embeddings returned by structure inference.\nValue: A switch taking no value.\nIf omitted: Leave this switch false.\nConditions: The writer saves embeddings_<record-id>.npz when embeddings are present.\nExample: Use true in the documented upstream-predict task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write_embeddings"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "prediction_directories",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Collected prediction directories",
          "doc": "Collect every boltz_results_* directory at the CWL working-directory root or in one immediate subdirectory. This covers the documented results and batch-results parents. Use a clean CWL working directory, keep the output parent free of the boltz_results_ prefix, and avoid duplicate result basenames across parents: standard CWL export can merge such directories. These broad matches are not an inventory of successful current inputs. Compare the selected parent and current input IDs with the exported tree. Deeper, hidden and external output parents require a persistent mounted destination and separate retrieval.",
          "outputBinding": {
            "glob": [
              "boltz_results_*/",
              "*/boltz_results_*/"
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
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Directory collection matches all boltz_results_* names at the root and one immediate subdirectory, including old directories. Use a clean workspace and distinct result basenames; an output parent with that prefix also matches. Deeper, hidden or external destinations must be persistent, writable and mounted. Standard error remains in the runner log."
        ],
        "basis": "The fixed tag, installed upstream 2.2.1 source and the named package help define this entry."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py"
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
                "input": "data_file"
              },
              {
                "input": "data_directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "cache"
              },
              {
                "input": "checkpoint"
              },
              {
                "input": "devices"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "recycling_steps"
              },
              {
                "input": "sampling_steps"
              },
              {
                "input": "diffusion_samples"
              },
              {
                "input": "max_parallel_samples"
              },
              {
                "input": "step_scale"
              },
              {
                "input": "write_full_pae"
              },
              {
                "input": "write_full_pde"
              },
              {
                "input": "output_format"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "override"
              },
              {
                "input": "seed"
              },
              {
                "input": "use_msa_server"
              },
              {
                "input": "msa_server_url"
              },
              {
                "input": "msa_pairing_strategy"
              },
              {
                "input": "msa_server_username"
              },
              {
                "input": "msa_server_password"
              },
              {
                "input": "api_key_header"
              },
              {
                "input": "api_key_value"
              },
              {
                "input": "use_potentials"
              },
              {
                "input": "model"
              },
              {
                "input": "method"
              },
              {
                "input": "preprocessing_threads"
              },
              {
                "input": "affinity_mw_correction"
              },
              {
                "input": "sampling_steps_affinity"
              },
              {
                "input": "diffusion_samples_affinity"
              },
              {
                "input": "affinity_checkpoint"
              },
              {
                "input": "max_msa_seqs"
              },
              {
                "input": "subsample_msa"
              },
              {
                "input": "num_subsampled_msa"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "write_embeddings"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-data-source",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_directory"
                      }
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
                          "input": "data_file"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "data_directory"
                        }
                      }
                    ]
                  }
                }
              ]
            },
            "doc": "Supply one input file or one flat input directory for prediction.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "help"
                }
              }
            }
          },
          {
            "key": "choice-model",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "boltz1"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "boltz2"
                }
              ]
            },
            "doc": "Choose a value accepted by the release's CLI.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "model"
                  }
                }
              ]
            }
          },
          {
            "key": "choice-accelerator",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "accelerator"
                  },
                  "value": "gpu"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "accelerator"
                  },
                  "value": "cpu"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "accelerator"
                  },
                  "value": "tpu"
                }
              ]
            },
            "doc": "Choose a value accepted by the release's CLI.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "accelerator"
                  }
                }
              ]
            }
          },
          {
            "key": "choice-output_format",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "pdb"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "mmcif"
                }
              ]
            },
            "doc": "Choose a value accepted by the release's CLI.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "output_format"
                  }
                }
              ]
            }
          },
          {
            "key": "method-requires-boltz2",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "model"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "boltz2"
                }
              ]
            },
            "doc": "Method conditioning is supported with Boltz-2.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "method"
                  }
                }
              ]
            }
          },
          {
            "key": "exclusive-authentication",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "api_key_value"
                }
              }
            },
            "doc": "The input processor accepts basic authentication or an API key. Supplying both is rejected.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "msa_server_username"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "msa_server_username"
                      },
                      "value": ""
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "msa_server_password"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "msa_server_password"
                      },
                      "value": ""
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
            "label": "Read this command's help",
            "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
            "kind": "query",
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
                "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "yaml-file",
            "label": "Predict from a YAML file",
            "doc": "Provide a YAML file with distinct chain identifiers and valid molecule definitions. The neutral example uses the release's small protein/DNA fixture with msa: empty. Prepare the full Boltz-2 cache first. The result directory is results/boltz_results_toy/.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "cache"
              },
              {
                "input": "checkpoint"
              },
              {
                "input": "devices"
              },
              {
                "input": "recycling_steps"
              },
              {
                "input": "sampling_steps"
              },
              {
                "input": "diffusion_samples"
              },
              {
                "input": "max_parallel_samples"
              },
              {
                "input": "step_scale"
              },
              {
                "input": "write_full_pae"
              },
              {
                "input": "write_full_pde"
              },
              {
                "input": "output_format"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "override"
              },
              {
                "input": "seed"
              },
              {
                "input": "use_potentials"
              },
              {
                "input": "preprocessing_threads"
              },
              {
                "input": "max_msa_seqs"
              },
              {
                "input": "subsample_msa"
              },
              {
                "input": "num_subsampled_msa"
              },
              {
                "input": "write_embeddings"
              }
            ],
            "common": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "no_kernels"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a YAML file with distinct chain identifiers and valid molecule definitions. The neutral example uses the release's small protein/DNA fixture with msa: empty. Prepare the full Boltz-2 cache first. The result directory is results/boltz_results_toy/.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-out_dir",
                "doc": "Exercise out_dir in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-cache",
                "doc": "Exercise cache in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cache"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "model-cache"
                    }
                  }
                ]
              },
              {
                "key": "option-checkpoint",
                "doc": "Exercise checkpoint in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "checkpoint"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.ckpt"
                    }
                  }
                ]
              },
              {
                "key": "option-devices",
                "doc": "Exercise devices in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "devices"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "option-accelerator",
                "doc": "Exercise accelerator in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-recycling_steps",
                "doc": "Exercise recycling_steps in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "recycling_steps"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "option-sampling_steps",
                "doc": "Exercise sampling_steps in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sampling_steps"
                    },
                    "value": 200
                  }
                ]
              },
              {
                "key": "option-diffusion_samples",
                "doc": "Exercise diffusion_samples in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "diffusion_samples"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "option-max_parallel_samples",
                "doc": "Exercise max_parallel_samples in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "max_parallel_samples"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "option-step_scale",
                "doc": "Exercise step_scale in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "step_scale"
                    },
                    "value": 1.5
                  }
                ]
              },
              {
                "key": "option-write_full_pae",
                "doc": "Exercise write_full_pae in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "write_full_pae"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-write_full_pde",
                "doc": "Exercise write_full_pde in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "write_full_pde"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-output_format",
                "doc": "Exercise output_format in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "mmcif"
                  }
                ]
              },
              {
                "key": "option-num_workers",
                "doc": "Exercise num_workers in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "num_workers"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "option-override",
                "doc": "Exercise override in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "override"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-seed",
                "doc": "Exercise seed in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "option-use_potentials",
                "doc": "Exercise use_potentials in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "use_potentials"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-preprocessing_threads",
                "doc": "Exercise preprocessing_threads in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "preprocessing_threads"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "option-max_msa_seqs",
                "doc": "Exercise max_msa_seqs in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "max_msa_seqs"
                    },
                    "value": 8192
                  }
                ]
              },
              {
                "key": "option-subsample_msa",
                "doc": "Exercise subsample_msa in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "subsample_msa"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-num_subsampled_msa",
                "doc": "Exercise num_subsampled_msa in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "num_subsampled_msa"
                    },
                    "value": 1024
                  }
                ]
              },
              {
                "key": "option-no_kernels",
                "doc": "Exercise no_kernels in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-write_embeddings",
                "doc": "Exercise write_embeddings in this file-input task. Refer to its field description and prepare any additional resource.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "write_embeddings"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-yaml-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "flat-batch",
            "label": "Predict a directory of records",
            "doc": "Put only supported input files in batch/. Give each file a unique stem. Supply the prepared model cache. The output parent contains boltz_results_batch/ with per-record predictions and a shared processed manifest.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_directory"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "out_dir"
              }
            ],
            "common": [
              {
                "input": "data_directory"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "out_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Put only supported input files in batch/. Give each file a unique stem. Supply the prepared model cache. The output parent contains boltz_results_batch/ with per-record predictions and a shared processed manifest.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "batch-results"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-flat-batch",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_directory"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "legacy-fasta",
            "label": "Read a deprecated FASTA input",
            "doc": "Use a FASTA header CHAIN_ID|ENTITY_TYPE|MSA_PATH. Protein single-sequence input may use >A|protein|empty. YAML supports more features. The packaged cache must be ready.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "no_kernels"
              }
            ],
            "common": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "no_kernels"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a FASTA header CHAIN_ID|ENTITY_TYPE|MSA_PATH. Protein single-sequence input may use >A|protein|empty. YAML supports more features. The packaged cache must be ready.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-legacy-fasta",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "boltz1-file",
            "label": "Use the earlier model generation",
            "doc": "Use a basic protein YAML input and a complete Boltz-1 cache containing ccd.pkl and boltz1_conf.ckpt. Keep Boltz-2-specific properties out of this input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "model"
              }
            ],
            "common": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "model"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a basic protein YAML input and a complete Boltz-1 cache containing ccd.pkl and boltz1_conf.ckpt. Keep Boltz-2-specific properties out of this input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-boltz1-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "data_file"
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "model"
                      },
                      "value": "boltz1"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "affinity-file",
            "label": "Read a YAML affinity request",
            "doc": "Use a YAML file describing a protein and one ligand, with properties.affinity.binder identifying that ligand chain. The ligand limit is 128 atoms after the parser's hydrogen handling. The documented applicability is protein-small-molecule binding. The example is a synthetic protein with glycerol for input-format checking, and carries no measured binding claim. Prepare the complete Boltz-2 cache.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "model"
              },
              {
                "input": "affinity_mw_correction"
              },
              {
                "input": "sampling_steps_affinity"
              },
              {
                "input": "diffusion_samples_affinity"
              },
              {
                "input": "affinity_checkpoint"
              },
              {
                "input": "method"
              }
            ],
            "common": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "model"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a YAML file describing a protein and one ligand, with properties.affinity.binder identifying that ligand chain. The ligand limit is 128 atoms after the parser's hydrogen handling. The documented applicability is protein-small-molecule binding. The example is a synthetic protein with glycerol for input-format checking, and carries no measured binding claim. Prepare the complete Boltz-2 cache.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  }
                ]
              },
              {
                "key": "option-affinity_mw_correction",
                "doc": "Illustrate the affinity_mw_correction option for this property request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  },
                  {
                    "ref": {
                      "input": "affinity_mw_correction"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-sampling_steps_affinity",
                "doc": "Illustrate the sampling_steps_affinity option for this property request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  },
                  {
                    "ref": {
                      "input": "sampling_steps_affinity"
                    },
                    "value": 200
                  }
                ]
              },
              {
                "key": "option-diffusion_samples_affinity",
                "doc": "Illustrate the diffusion_samples_affinity option for this property request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  },
                  {
                    "ref": {
                      "input": "diffusion_samples_affinity"
                    },
                    "value": 5
                  }
                ]
              },
              {
                "key": "option-affinity_checkpoint",
                "doc": "Illustrate the affinity_checkpoint option for this property request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  },
                  {
                    "ref": {
                      "input": "affinity_checkpoint"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.ckpt"
                    }
                  }
                ]
              },
              {
                "key": "option-method",
                "doc": "Illustrate the method option for this property request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "affinity.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz2"
                  },
                  {
                    "ref": {
                      "input": "method"
                    },
                    "value": "other"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-affinity-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "data_file"
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "model"
                      },
                      "value": "boltz2"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "affinity",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "remote-msa",
            "label": "Request missing alignments from a service",
            "doc": "The YAML contains protein chains whose MSA is omitted. Enable the server mode and use an authorized service. This operation requires network access. The local catalog tests validate its inputs and binding only.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "use_msa_server"
              },
              {
                "input": "msa_server_url"
              },
              {
                "input": "msa_pairing_strategy"
              },
              {
                "input": "msa_server_username"
              },
              {
                "input": "msa_server_password"
              },
              {
                "input": "api_key_header"
              },
              {
                "input": "api_key_value"
              }
            ],
            "common": [
              {
                "input": "data_file"
              },
              {
                "input": "accelerator"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "no_kernels"
              },
              {
                "input": "use_msa_server"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The YAML contains protein chains whose MSA is omitted. Enable the server mode and use an authorized service. This operation requires network access. The local catalog tests validate its inputs and binding only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "server.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "use_msa_server"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "basic-authentication",
                "doc": "Illustrate service configuration with fictitious basic credentials.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "server.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "use_msa_server"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "msa_server_url"
                    },
                    "value": "https://msa.example.org"
                  },
                  {
                    "ref": {
                      "input": "msa_pairing_strategy"
                    },
                    "value": "greedy"
                  },
                  {
                    "ref": {
                      "input": "msa_server_username"
                    },
                    "value": "demo-user"
                  },
                  {
                    "ref": {
                      "input": "msa_server_password"
                    },
                    "value": "demo-password"
                  }
                ]
              },
              {
                "key": "api-key",
                "doc": "Illustrate alternative API-key authentication with a fictitious value.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "server.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "accelerator"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "no_kernels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "use_msa_server"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "api_key_header"
                    },
                    "value": "X-API-Key"
                  },
                  {
                    "ref": {
                      "input": "api_key_value"
                    },
                    "value": "demo-key"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-remote-msa",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "data_file"
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "use_msa_server"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "predictions",
              "resources"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "predictions",
            "label": "Prediction tree",
            "doc": "After success, inspect <out_dir>/boltz_results_<input-stem>/predictions/<record-id>/ for <record-id>_model_<rank>.cif or .pdb, confidence_<record-id>_model_<rank>.json and plddt_<record-id>_model_<rank>.npz. Ranks start at 0 in decreasing confidence order. PAE/PDE NPZ arrays depend on the respective switches and available predictions. The processed/manifest.json is rebuilt from all record JSON files present in processed/records, including retained records from earlier runs. Individual parse errors may be printed and skipped. For a reused output tree, compare the current input IDs, processing log and each expected product. Old or renamed inputs and their outputs can remain. A same-name prediction directory, even when empty, causes structure prediction to be skipped without --override. A fresh output parent gives a clean per-run result inventory.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/data/write/writer.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/docs/prediction.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/independent-full/collection-02/result.json"
            ]
          },
          {
            "key": "affinity",
            "label": "Affinity record",
            "doc": "For a valid Boltz-2 affinity request, predictions/<record-id>/affinity_<record-id>.json contains the model's affinity value and binding-probability fields. The value uses log10(IC50 in micromolar), and the probability field is between 0 and 1. Read both with the original YAML and processed record. These are model estimates.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/data/write/writer.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/docs/prediction.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/independent-full/collection-02/result.json"
            ]
          },
          {
            "key": "resources",
            "label": "Resource access",
            "doc": "The selected cache must contain the model checkpoint and chemical-component files. File staging and container mounts must expose all referenced resources.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Rules check input selection, CLI choices and model/method compatibility. They do not open YAML/FASTA contents, confirm checkpoint compatibility, inspect device availability or infer scientific validity."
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
      "id": "#download-assets",
      "class": "CommandLineTool",
      "label": "Prepare the resource cache",
      "doc": "Select the pinned Boltz-2, Boltz-1 or combined resource set. This package helper records fixed sizes and SHA-256 values. The check command reads the selected cache. The download command writes files, resumes .part downloads, extracts Boltz-2 components and writes TAFFISH_BOLTZ_ASSETS.json. An actual download needs network access and a writable destination. Automatic discovered mounts are read-only. This CWL captures stdout. For an actual download, choose a persistent writable destination outside the CWL temporary work directory and mount it at the same absolute path. The helper's files are retained at that destination.",
      "baseCommand": [
        "taf-boltz",
        "boltz-download-assets"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read this command's help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the options accepted by this entry and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "data_root",
          "label": "Cache directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--data-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the directory in which to create or resume the cache.\nValue: A writable directory path, created if absent.\nIf omitted: Use the current directory.\nConditions: An actual download and extraction require additional free space beyond the compressed downloads.\nExample: Use \"model-cache\" in the documented download-assets task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--data-root"
          }
        },
        {
          "id": "model",
          "label": "Resource generation",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--model",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose which pinned resource set to process.\nValue: boltz2, boltz1 or all.\nIf omitted: Use boltz2.\nConditions: The all selection includes both full sets.\nExample: Use \"boltz2\" in the documented download-assets task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model"
          }
        },
        {
          "id": "list_models",
          "label": "List resource sets",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--list-models"
          },
          "doc": "Purpose: Print supported resource selections and exit.\nValue: A switch taking no value.\nIf omitted: Continue the selected cache operation.\nConditions: No cache is needed for this query.\nExample: Use true in the documented download-assets task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--list-models"
          }
        },
        {
          "id": "force",
          "label": "Replace invalid resources",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--force"
          },
          "doc": "Purpose: Allow replacement of invalid existing files, partial downloads and incomplete extracted resources.\nValue: A switch taking no value.\nIf omitted: Leave this switch disabled.\nConditions: A complete valid resource is reused. An incomplete mols directory can be removed and replaced.\nExample: Use true in the documented download-assets task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force"
          }
        },
        {
          "id": "dry_run",
          "label": "Inspect the download plan",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--dry-run"
          },
          "doc": "Purpose: Print pinned URLs, sizes, hashes and source revisions without downloading or creating the destination.\nValue: A switch taking no value.\nIf omitted: Leave this switch disabled.\nConditions: No model files are required for this query.\nExample: Use true in the documented download-assets task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dry-run"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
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
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "The fixed tag, installed upstream 2.2.1 source and the named package help define this entry."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py"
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
                "input": "data_root"
              },
              {
                "input": "model"
              },
              {
                "input": "list_models"
              },
              {
                "input": "force"
              },
              {
                "input": "dry_run"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "known-resource-set",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "boltz1"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "boltz2"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "all"
                }
              ]
            },
            "doc": "Choose a known resource set.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "model"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read this command's help",
            "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
            "kind": "query",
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
                "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "list",
            "label": "List supported resource sets",
            "doc": "Print the three selections and exit without reading or changing model files.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "list_models"
              }
            ],
            "common": [
              {
                "input": "list_models"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the three selections and exit without reading or changing model files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list_models"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "list_models"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "plan",
            "label": "Inspect resources before download",
            "doc": "Print the resource list for the selected model without creating a cache.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dry_run"
              },
              {
                "input": "model"
              }
            ],
            "common": [
              {
                "input": "dry_run"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the resource list for the selected model without creating a cache.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "all",
                "doc": "Inspect both complete sets.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "all"
                  }
                ]
              },
              {
                "key": "earlier",
                "doc": "Inspect the earlier generation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz1"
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
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "list_models"
                            }
                          }
                        }
                      ]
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "prepare",
            "label": "Prepare a writable cache",
            "doc": "Provide a writable model-cache destination and network access. Existing verified files are reused. Interrupted .part files resume. Inspect the helper's final manifest and run check-assets after preparation.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_root"
              },
              {
                "input": "force"
              },
              {
                "input": "model"
              }
            ],
            "common": [
              {
                "input": "data_root"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a writable model-cache destination and network access. Existing verified files are reused. Interrupted .part files resume. Inspect the helper's final manifest and run check-assets after preparation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_root"
                    },
                    "value": "model-cache"
                  }
                ]
              },
              {
                "key": "replace-invalid",
                "doc": "Explicitly permit replacement of invalid existing cache files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_root"
                    },
                    "value": "model-cache"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "both",
                "doc": "Prepare both model sets.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_root"
                    },
                    "value": "model-cache"
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "all"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-prepare",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "list_models"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "dry_run"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_root"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "cache",
            "label": "Resource cache",
            "doc": "The selected directory contains fixed resource files. A successful preparation also writes TAFFISH_BOLTZ_ASSETS.json and, for Boltz-2, extracts mols/. Validation reports missing, wrong-sized or wrong-hash files on stderr and returns 1. A successful check returns 0.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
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
      "id": "#check-assets",
      "class": "CommandLineTool",
      "label": "Validate the resource cache",
      "doc": "Select the pinned Boltz-2, Boltz-1 or combined resource set. This package helper records fixed sizes and SHA-256 values. The check command reads the selected cache. The download command writes files, resumes .part downloads, extracts Boltz-2 components and writes TAFFISH_BOLTZ_ASSETS.json. An actual download needs network access and a writable destination. Automatic discovered mounts are read-only. When running this entry through CWL, place staged File/Directory paths and their resolved source paths under a shared parent. Bind that parent at the same absolute container path with the backend run-argument environment variable, for example TAFFISH_DOCKER_RUN_ARGS or TAFFISH_PODMAN_RUN_ARGS. The default wrapper bind covers its working directory, while CWL staging can place inputs outside it. String paths to writable destinations must also be visible and writable in the container.",
      "baseCommand": [
        "taf-boltz",
        "boltz-check-assets"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read this command's help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the options accepted by this entry and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "data_root",
          "label": "Cache directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--data-root",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the cache to validate.\nValue: An existing resource directory.\nIf omitted: Use BOLTZ_CACHE or the current directory.\nConditions: The full selected resource set must be available.\nExample: Use \"model-cache\" in the documented check-assets task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--data-root"
          }
        },
        {
          "id": "model",
          "label": "Resource generation",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--model",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose which pinned resource set to process.\nValue: boltz2, boltz1 or all.\nIf omitted: Use boltz2.\nConditions: The all selection includes both full sets.\nExample: Use \"boltz2\" in the documented check-assets task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model"
          }
        },
        {
          "id": "list_models",
          "label": "List resource sets",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--list-models"
          },
          "doc": "Purpose: Print supported resource selections and exit.\nValue: A switch taking no value.\nIf omitted: Continue the selected cache operation.\nConditions: No cache is needed for this query.\nExample: Use true in the documented check-assets task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--list-models"
          }
        },
        {
          "id": "quick",
          "label": "Check sizes only",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--quick"
          },
          "doc": "Purpose: Skip SHA-256 checks while requiring exact file sizes and the named nonempty extracted components.\nValue: A switch taking no value.\nIf omitted: Leave this switch disabled.\nConditions: A size-only check does not establish content integrity.\nExample: Use true in the documented check-assets task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quick"
          }
        },
        {
          "id": "load_checkpoint",
          "label": "Load checkpoint containers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--load-checkpoint"
          },
          "doc": "Purpose: After file validation, deserialize checkpoint dictionaries on CPU.\nValue: A switch taking no value.\nIf omitted: Leave this switch disabled.\nConditions: Use trusted checkpoint files. This step can require substantial memory.\nExample: Use true in the documented check-assets task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--load-checkpoint"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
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
          "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "The fixed tag, installed upstream 2.2.1 source and the named package help define this entry."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py"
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
                "input": "data_root"
              },
              {
                "input": "model"
              },
              {
                "input": "list_models"
              },
              {
                "input": "quick"
              },
              {
                "input": "load_checkpoint"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "known-resource-set",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "boltz1"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "boltz2"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "model"
                  },
                  "value": "all"
                }
              ]
            },
            "doc": "Choose a known resource set.",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "model"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read this command's help",
            "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
            "kind": "query",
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
                "doc": "Print the options accepted by this entry and exit. No input dataset is required.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "list",
            "label": "List supported resource sets",
            "doc": "Print the three selections and exit without reading or changing model files.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "list_models"
              }
            ],
            "common": [
              {
                "input": "list_models"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the three selections and exit without reading or changing model files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list_models"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "list_models"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "validate",
            "label": "Validate a prepared cache",
            "doc": "Provide the full model-cache directory. Read the exit status and stderr before accepting its readiness. By default file sizes and SHA-256 values are checked.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_root"
              },
              {
                "input": "quick"
              },
              {
                "input": "load_checkpoint"
              },
              {
                "input": "model"
              }
            ],
            "common": [
              {
                "input": "data_root"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the full model-cache directory. Read the exit status and stderr before accepting its readiness. By default file sizes and SHA-256 values are checked.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_root"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "model-cache"
                    }
                  }
                ]
              },
              {
                "key": "quick",
                "doc": "Check exact sizes and component presence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_root"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "model-cache"
                    }
                  },
                  {
                    "ref": {
                      "input": "quick"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "load",
                "doc": "Validate then deserialize trusted checkpoints.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_root"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "model-cache"
                    }
                  },
                  {
                    "ref": {
                      "input": "load_checkpoint"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "both-models",
                "doc": "Check both model sets.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_root"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "model-cache"
                    }
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "all"
                  }
                ]
              },
              {
                "key": "earlier-model",
                "doc": "Check Boltz-1 files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_root"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "model-cache"
                    }
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "boltz1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-validate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "list_models"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_root"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
                  "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read task progress or the requested help report from captured_stdout. Scientific results and cache changes use the paths described by the task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect standard error and the exit status for invalid arguments, incomplete resources, skipped inputs or runtime failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
            ]
          },
          {
            "key": "cache",
            "label": "Resource cache",
            "doc": "The selected directory contains fixed resource files. A successful preparation also writes TAFFISH_BOLTZ_ASSETS.json and, for Boltz-2, extracts mols/. Validation reports missing, wrong-sized or wrong-hash files on stderr and returns 1. A successful check returns 0.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/upstream/src/boltz/main.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-assets.py",
              "../../../../../../logs/bio/tools/boltz/2.2.1-r1/rev-1/source/package/docker/boltz-entrypoint.py"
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
