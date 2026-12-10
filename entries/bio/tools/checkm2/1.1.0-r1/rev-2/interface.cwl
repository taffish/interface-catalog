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
  "taffish:entryBasis": "The tagged launcher, release-matched CheckM2 1.1.0 console and installed argparse code identify the three host forms, the callable native menu and its predict, database and testrun subcommands. Bundled independent dependencies have separate ownership.",
  "taffish:app": {
    "repository": "https://github.com/taffish/checkm2",
    "name": "checkm2",
    "version": "1.1.0-r1",
    "command": "taf-checkm2"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a CheckM2 task",
      "doc": "Read the packaging help, then choose native prediction, database management or the bundled self-test. The host also accepts -h.",
      "baseCommand": [
        "taf-checkm2",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the packaging help, then choose native prediction, database management or the bundled self-test. The host also accepts -h.",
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
          "doc": "Read the packaging help, then choose native prediction, database management or the bundled self-test. The host also accepts -h."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read host or compiler diagnostics on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Original release launcher queries or compiler preview without a container workload."
          ],
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#checkm2",
            "#native-version",
            "#predict",
            "#database",
            "#testrun"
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
            "label": "Choose a CheckM2 task",
            "doc": "Read the packaging help, then choose native prediction, database management or the bundled self-test. The host also accepts -h.",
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
                "doc": "Read the packaging help, then choose native prediction, database management or the bundled self-test. The host also accepts -h.",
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
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/host-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the packaging help, then choose native prediction, database management or the bundled self-test. The host also accepts -h.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/host-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read host or compiler diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/host-help/stdout"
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
      "doc": "Read the TAFFISH repository, wrapper and packaging version 1.1.0-r1. The host also accepts -v.",
      "baseCommand": [
        "taf-checkm2",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH repository, wrapper and packaging version 1.1.0-r1. The host also accepts -v.",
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
          "doc": "Read the TAFFISH repository, wrapper and packaging version 1.1.0-r1. The host also accepts -v."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read host or compiler diagnostics on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Original release launcher queries or compiler preview without a container workload."
          ],
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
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
            "doc": "Read the TAFFISH repository, wrapper and packaging version 1.1.0-r1. The host also accepts -v.",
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
                "doc": "Read the TAFFISH repository, wrapper and packaging version 1.1.0-r1. The host also accepts -v.",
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
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/host-version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH repository, wrapper and packaging version 1.1.0-r1. The host also accepts -v.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/host-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read host or compiler diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/host-version/stdout"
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
      "label": "Preview the generated launcher",
      "doc": "Print the compiled runner for the default CheckM2 invocation. To inspect a populated command, append checkm2 and its subcommand arguments after --compile in a terminal.",
      "baseCommand": [
        "taf-checkm2",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the compiled runner for the default CheckM2 invocation. To inspect a populated command, append checkm2 and its subcommand arguments after --compile in a terminal.",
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
          "doc": "Print the compiled runner for the default CheckM2 invocation. To inspect a populated command, append checkm2 and its subcommand arguments after --compile in a terminal."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read host or compiler diagnostics on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form previews the default runner. A terminal can append the native invocation; sixteen Docker and Podman compiled argv paths were compared."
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
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Original release launcher queries or compiler preview without a container workload."
          ],
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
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
            "label": "Preview the generated launcher",
            "doc": "Print the compiled runner for the default CheckM2 invocation. To inspect a populated command, append checkm2 and its subcommand arguments after --compile in a terminal.",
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
                "doc": "Print the compiled runner for the default CheckM2 invocation. To inspect a populated command, append checkm2 and its subcommand arguments after --compile in a terminal.",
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
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/docker-default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the compiled runner for the default CheckM2 invocation. To inspect a populated command, append checkm2 and its subcommand arguments after --compile in a terminal.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read host or compiler diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/docker-default/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      }
    },
    {
      "id": "#checkm2",
      "class": "CommandLineTool",
      "label": "Choose a CheckM2 subcommand",
      "doc": "Read the native menu with no arguments or select predict, database or testrun. The release wrapper with no arguments also runs this menu. For a subcommand put the literal checkm2 before its name. Shared monitoring switches are described on the subcommands where they have an effect.",
      "baseCommand": [
        "taf-checkm2",
        "checkm2"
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
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the accepted spellings and usage of this CheckM2 command.\nValue: A switch without a value. The short spelling is -h.\nIf omitted: The command continues to its selected action.\nConditions: No bin, database or output directory is needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "help_word",
          "label": "Use the help word",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "help"
          },
          "doc": "Purpose: Select the custom native menu using the positional word help.\nValue: A switch in this form emits the single word help.\nIf omitted: The bare root also shows the menu.\nConditions: Use this word as the first native argument.\nExample: Enable the help word."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The menu or native version is printed on stdout.",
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
          "doc": "The menu or native version is printed on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Parse and startup errors go to stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Pre-subcommand placements of --debug, --quiet and --lowmem are not bound on this menu. Put them after a subcommand. A lone --debug reaches a native error."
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
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Compared the bare menu, help word and upstream version in the fixed amd64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#native-version",
            "#predict",
            "#database",
            "#testrun"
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
              },
              {
                "input": "help_word"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "menu",
            "label": "Read the native menu",
            "doc": "Supply no data. Read stdout and choose one of the three release-owned subcommands.",
            "kind": "navigation",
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
                "input": "help_word"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply no data. Read stdout and choose one of the three release-owned subcommands.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-menu",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help_word"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help_word"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "read-help",
            "label": "Display the native command menu",
            "doc": "Request the menu with --help and choose a subcommand.",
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
                "doc": "Request the menu with --help and choose a subcommand.",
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
                "key": "select-read-help",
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
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "literal-help",
            "label": "Read the menu using the help word",
            "doc": "Pass the literal help as the first native argument. The packaged program prints the same menu.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help_word"
              }
            ],
            "common": [
              {
                "input": "help_word"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass the literal help as the first native argument. The packaged program prints the same menu.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help_word"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-literal-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "help_word"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help_word"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The menu or native version is printed on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Parse and startup errors go to stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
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
      }
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Read the CheckM2 version",
      "doc": "Read the release's scientific program version, printed separately from the TAFFISH wrapper metadata.",
      "baseCommand": [
        "taf-checkm2",
        "checkm2",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "One program version line.",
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
          "doc": "One program version line."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect startup diagnostics on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The unmodified program returned the upstream version."
          ],
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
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
            "label": "Read the CheckM2 version",
            "doc": "Supply no data. Read 1.1.0 from stdout.",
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
                "doc": "Supply no data. Read 1.1.0 from stdout.",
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
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "One program version line.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect startup diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/root-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/host-01/result.json"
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
      "label": "Estimate genome-bin quality",
      "doc": "Estimate completeness and contamination for assembled bins or pre-called proteins. Supply an input selection, a writable destination and access to the CheckM2 v3 reference. Check the TSV alongside the raw assemblies or protein files, the matching caches and checkm2.log.",
      "baseCommand": [
        "taf-checkm2",
        "checkm2",
        "predict"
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
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the accepted spellings and usage of this CheckM2 command.\nValue: A switch without a value. The short spelling is -h.\nIf omitted: The command continues to its selected action.\nConditions: No bin, database or output directory is needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Show the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the installed CheckM2 program version and exit.\nValue: A switch without a value.\nIf omitted: No version line is requested.\nConditions: The subcommand accepts this query without its ordinary inputs. The host has a separate packaging version.\nExample: Enable --version to read 1.1.0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "debug",
          "label": "Include debug logs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--debug"
          },
          "doc": "Purpose: Include configuration, progress details and numerical-library diagnostics where emitted.\nValue: A switch without a value.\nIf omitted: Ordinary INFO messages are enabled unless --quiet is set.\nConditions: Put it after the subcommand. In this release --debug takes priority over --quiet.\nExample: Enable --debug for a diagnostic run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "quiet",
          "label": "Limit logging to errors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress INFO and WARNING messages from CheckM2's configured logger.\nValue: A switch without a value.\nIf omitted: Ordinary INFO messages are shown.\nConditions: Direct stdout writes and library messages can still appear. A simultaneous --debug takes precedence.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          }
        },
        {
          "id": "lowmem",
          "label": "Reduce search memory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--lowmem"
          },
          "doc": "Purpose: Use a smaller DIAMOND block size for the CheckM2 search.\nValue: A switch without a value.\nIf omitted: The search requests a block size of 2.\nConditions: Low-memory mode requests 0.5 and may take longer. Cached searches are not repeated.\nExample: Enable --lowmem.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lowmem"
          }
        },
        {
          "id": "directory",
          "label": "Directory of bins",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Process entries with matching filenames in one directory.\nValue: A Directory of nucleotide FASTA files, or of predicted protein FASTA files when --genes is set.\nIf omitted: Provide the selected file list instead.\nConditions: A single directory selects this branch. Match the final suffix with --extension, for example .faa for proteins. For a nucleotide directory filtered by .fna.gz, beta.fna.gz appears as beta.fna in the report. For compressed proteins use the explicit file list to decompress each file.\nExample: Supply bins with alpha.fna and beta.fna.",
          "taffish:cli": {
            "origin": "local",
            "long": "--input",
            "short": "-i"
          }
        },
        {
          "id": "files",
          "label": "Selected bin files",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--input",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Analyze the named files even when their original suffixes differ.\nValue: One or more File objects, passed as separate words after a single --input. Plain FASTA and individual gzip-compressed files are supported.\nIf omitted: Provide one directory instead.\nConditions: Use distinct stems after removal of compression and format extensions. If two files normalize to the same name, the later file replaces the earlier one and only one bin is scored. Empty explicit files fail in this release.\nExample: Select alpha.fna and beta.fna.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--input",
            "short": "-i"
          }
        },
        {
          "id": "out_dir",
          "label": "Output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--output-directory",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where the report, log and intermediate directories are written. The option also accepts --output_directory and -o.\nValue: A writable directory path, supplied as text so a new directory can be created.\nIf omitted: A prediction requires a destination.\nConditions: A fresh run accepts a new or empty directory. --force clears a nonempty one before later validation. --resume needs an existing directory visible inside the job. Use a dedicated copy when preserving an earlier run.\nExample: Use out relative to the writable job directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-directory",
            "short": "-o"
          }
        },
        {
          "id": "general",
          "label": "Report general completeness",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--general"
          },
          "doc": "Purpose: Select the gradient-boosted completeness estimate for the report.\nValue: A switch without a value.\nIf omitted: The automatic selector chooses the reported completeness model unless another reporting mode is selected.\nConditions: Choose at most one of --general, --specific and --allmodels. Both models are still evaluated internally.\nExample: Enable --general and read Completeness_General.",
          "taffish:cli": {
            "origin": "local",
            "long": "--general"
          }
        },
        {
          "id": "specific",
          "label": "Report specific completeness",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--specific"
          },
          "doc": "Purpose: Select the neural-network completeness estimate for the report.\nValue: A switch without a value.\nIf omitted: The automatic selector operates unless another mode is selected.\nConditions: Choose at most one of --general, --specific and --allmodels. The contamination column still comes from the general model.\nExample: Enable --specific and read Completeness_Specific.",
          "taffish:cli": {
            "origin": "local",
            "long": "--specific"
          }
        },
        {
          "id": "both_models",
          "label": "Report both completeness models",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--allmodels"
          },
          "doc": "Purpose: Keep separate completeness estimates and the name of the model that automatic selection would use.\nValue: A switch without a value.\nIf omitted: One completeness value is normally reported.\nConditions: Choose at most one of --allmodels, --general and --specific. Additional_Notes records qualifying disagreements.\nExample: Enable --allmodels and compare Completeness_General with Completeness_Specific.",
          "taffish:cli": {
            "origin": "local",
            "long": "--allmodels"
          }
        },
        {
          "id": "genes",
          "label": "Use already predicted proteins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--genes"
          },
          "doc": "Purpose: Treat each input bin as a protein FASTA and skip nucleotide gene calling.\nValue: A switch without a value.\nIf omitted: Treat the inputs as nucleotide assemblies.\nConditions: Directory input keeps the normal .fna suffix filter until --extension changes it. Nucleotide-only assembly columns are absent for supplied proteins.\nExample: Enable --genes for proteins/ with --extension .faa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genes"
          }
        },
        {
          "id": "extension",
          "label": "Directory filename suffix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--extension",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose which entries in a single bin directory are scanned.\nValue: A literal, case-sensitive filename ending tested by endswith, such as .fna, .fna.gz or .faa.\nIf omitted: Directory mode uses .fna even when --genes is selected.\nConditions: For selected files, CheckM2 assigns fna or faa after copying or decompressing them and ignores this option. The spelling does not validate record contents.\nExample: Supply .faa to select uncompressed protein FASTA files in a directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extension",
            "short": "-x"
          }
        },
        {
          "id": "tmpdir",
          "label": "Temporary working directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 14,
            "prefix": "--tmpdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Change where CheckM2 creates temporary copies and search scratch files.\nValue: Text naming an existing, writable directory accessible to the runtime.\nIf omitted: Python chooses the temporary directory from its environment.\nConditions: A missing path fails during argument parsing. The search checks for at least 500 MiB of free space. Use a simple path accessible to the internal programs.\nExample: Use . inside a dedicated writable job directory with sufficient free space.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tmpdir"
          }
        },
        {
          "id": "force",
          "label": "Clear a previous output directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--force"
          },
          "doc": "Purpose: Allow a fresh run to remove all contents under its destination.\nValue: A switch without a value.\nIf omitted: A fresh run refuses a nonempty directory.\nConditions: Clearing happens before translation table, model and database checks. Operate only on a disposable destination. With --resume the resume branch takes precedence and skips this clearing step.\nExample: Enable --force only for an intentionally disposable out directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force"
          }
        },
        {
          "id": "resume",
          "label": "Reuse previous intermediates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--resume"
          },
          "doc": "Purpose: Reuse protein files and saved DIAMOND results from a prior compatible run.\nValue: A switch without a value.\nIf omitted: Run the gene or protein-input step and the search again.\nConditions: Supply the original input selection and a writable tree with protein_files and diamond_output/DIAMOND_RESULTS*.tsv. Check cache provenance yourself. Resumed reports omit nucleotide-assembly columns. Existing feature-vector files may also be collected. Record their names and checksums before resuming.\nExample: Use --resume on a dedicated copy named prior-run with retained intermediates.",
          "taffish:cli": {
            "origin": "local",
            "long": "--resume"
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
            "position": 17,
            "prefix": "--threads"
          },
          "doc": "Purpose: Choose the CPU worker count for this run.\nValue: A positive whole number of threads.\nIf omitted: The native default is one.\nConditions: Zero and negative integers are accepted by the argument parser but cannot provide a working analysis pool. Respect the job's CPU allocation.\nExample: Supply 2 threads.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "stdout_table",
          "label": "Also print the quality table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--stdout"
          },
          "doc": "Purpose: Print a human-readable aligned table to stdout after writing the TSV report.\nValue: A switch without a value.\nIf omitted: The TSV is still written. Progress messages can appear on stdout.\nConditions: Printed alignments and progress text are unsuitable as a replacement for parsing the tab-separated quality_report.tsv.\nExample: Enable --stdout and compare its displayed rows with out/quality_report.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--stdout"
          }
        },
        {
          "id": "cleanup",
          "label": "Remove search and protein intermediates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--remove_intermediates"
          },
          "doc": "Purpose: Delete protein_files and diamond_output at the end of a successful run.\nValue: A switch without a value.\nIf omitted: Retain the intermediate directories in the output folder.\nConditions: On resume, cleanup also removes the two reused cache directories. The report, log and all feature-vector files, including inherited ones, remain available.\nExample: Enable --remove_intermediates when the report alone will be retained.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remove_intermediates"
          }
        },
        {
          "id": "ttable",
          "label": "Nucleotide translation table",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--ttable"
          },
          "doc": "Purpose: Pass one genetic-code table to the gene caller in a fresh nucleotide run.\nValue: An integer from 1–6, 9–14, 16, 21–31 or 33.\nIf omitted: The nucleotide branch compares tables 4 and 11 by coding density and normally chooses 11.\nConditions: The parser validates the integer even for proteins or resume, where the gene-calling step is skipped. Consult checkm2.log and Translation_Table_Used for the actual choice.\nExample: Supply 11 for a nucleotide run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ttable"
          }
        },
        {
          "id": "db_file",
          "label": "Database for this run",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--database_path",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the named DIAMOND reference for this invocation and check its digest.\nValue: An existing, readable CheckM2 database file. The packaging specifies database v3, DOI 10.5281/zenodo.14897628.\nIf omitted: The program looks for an existing CHECKM2DB path and then its internal saved location.\nConditions: The file must be visible inside the container. Passing a path does not update the saved setting. A bad digest or a missing file can end the run.\nExample: Use CheckM2_database/uniref100.KO.1.dmnd from the verified resource.",
          "taffish:cli": {
            "origin": "local",
            "long": "--database_path"
          }
        },
        {
          "id": "debug_cos",
          "label": "Add cosine similarity",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--dbg_cos"
          },
          "doc": "Purpose: Add the similarity to the reference feature data as a column of the final quality table.\nValue: A switch without a value.\nIf omitted: The table omits Cosine_Similarity.\nConditions: The value is rounded to two decimals in quality_report.tsv. This option does not create a separate cosine-score file.\nExample: Enable --dbg_cos and inspect Cosine_Similarity.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dbg_cos"
          }
        },
        {
          "id": "vectors",
          "label": "Save model feature vectors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--dbg_vectors"
          },
          "doc": "Purpose: Write each chunk's tabular model inputs to a pandas pickle in the run directory.\nValue: A switch without a value.\nIf omitted: This invocation writes no feature-vector pickle. On resume, CWL can still return existing matching files.\nConditions: Chunks are numbered from one and contain up to 250 bins each. On resume, current chunks overwrite the same filenames while unused earlier chunks can remain. Compare names and checksums with the prior run. Read pickles only from a trusted source.\nExample: Enable --dbg_vectors and look for out/feature_vectors_1.pkl.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dbg_vectors"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stage progress may be printed here. --stdout adds a human-formatted table after writing quality_report.tsv.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "reports",
          "label": "Quality report",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Quality report matched at the job root or under one immediate subdirectory.",
          "outputBinding": {
            "glob": [
              "quality_report.tsv",
              "*/quality_report.tsv"
            ]
          }
        },
        {
          "id": "run_logs",
          "label": "Run log",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Run log matched at the job root or under one immediate subdirectory.",
          "outputBinding": {
            "glob": [
              "checkm2.log",
              "*/checkm2.log"
            ]
          }
        },
        {
          "id": "proteins_out",
          "label": "Protein intermediates",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "doc": "Protein intermediates matched at the job root or under one immediate subdirectory.",
          "outputBinding": {
            "glob": [
              "protein_files",
              "*/protein_files"
            ]
          }
        },
        {
          "id": "search_out",
          "label": "Search intermediates",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "doc": "Search intermediates matched at the job root or under one immediate subdirectory.",
          "outputBinding": {
            "glob": [
              "diamond_output",
              "*/diamond_output"
            ]
          }
        },
        {
          "id": "features_out",
          "label": "Feature vector files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Feature vector files matched at the job root or under one immediate subdirectory. On resume, this list includes matching files carried over in the supplied directory. Compare with a pre-run inventory.",
          "outputBinding": {
            "glob": [
              "feature_vectors_*.pkl",
              "*/feature_vectors_*.pkl"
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
          "doc": "Stage progress may be printed here. --stdout adds a human-formatted table after writing quality_report.tsv."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress logging, missing resources, permission failures and input diagnostics are written here. A failed run may already have created files or cleared the destination."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects matching filenames at the job root and one immediate non-hidden subdirectory, regardless of which invocation created them. Use a dedicated job directory. Deeper, hidden and external paths require separate retrieval. Prepare a writable copy of the earlier tree for a resume job and record its file checksums before execution. Stderr is in the runner log."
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
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Fixed Linux amd64 release and installed models ran on artificial assemblies and proteins with a small synthetic reference. Five quality reports and their actual inputs were independently compared; production database accuracy was not tested."
          ],
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Three resumed CWL jobs produced new quality reports and returned the byte-identical earlier feature file without --dbg_vectors, including after cache cleanup."
          ],
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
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
                "input": "version"
              },
              {
                "input": "debug"
              },
              {
                "input": "quiet"
              },
              {
                "input": "lowmem"
              },
              {
                "input": "directory"
              },
              {
                "input": "files"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "general"
              },
              {
                "input": "specific"
              },
              {
                "input": "both_models"
              },
              {
                "input": "genes"
              },
              {
                "input": "extension"
              },
              {
                "input": "tmpdir"
              },
              {
                "input": "force"
              },
              {
                "input": "resume"
              },
              {
                "input": "threads"
              },
              {
                "input": "stdout_table"
              },
              {
                "input": "cleanup"
              },
              {
                "input": "ttable"
              },
              {
                "input": "db_file"
              },
              {
                "input": "debug_cos"
              },
              {
                "input": "vectors"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "input-required",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "directory"
                  }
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
            "doc": "Choose a directory or supply at least one file after --input.",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "one-input-representation",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "directory"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "files"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of the bin selection for this form.",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "destination-required",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out_dir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "out_dir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Supply a writable destination path for the run.",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "general-or-specific",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "general"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "general"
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
                          "input": "specific"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "specific"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Only one native completeness reporting mode can be selected.",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "general-or-both_models",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "general"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "general"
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
                          "input": "both_models"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "both_models"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Only one native completeness reporting mode can be selected.",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "specific-or-both_models",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "specific"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "specific"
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
                          "input": "both_models"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "both_models"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Only one native completeness reporting mode can be selected.",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "translation-code",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 1
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 2
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 3
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 4
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 5
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 6
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 9
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 10
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 11
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 12
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 13
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 14
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 16
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 21
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 22
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 23
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 24
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 25
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 26
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 27
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 28
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 29
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 30
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 31
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ttable"
                  },
                  "value": 33
                }
              ]
            },
            "doc": "Use a translation-table number accepted by CheckM2 1.1.0.",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "version"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "version"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "ttable"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "read-help",
            "label": "Read command help",
            "doc": "Read the accepted arguments for this subcommand on stdout.",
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
                "doc": "Read the accepted arguments for this subcommand on stdout.",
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
                "key": "select-read-help",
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
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select --help alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "read-version",
            "label": "Read the upstream version",
            "doc": "Read CheckM2 1.1.0 on stdout without running an analysis.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read CheckM2 1.1.0 on stdout without running an analysis.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-read-version",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "version"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit --help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "assembled-directory",
            "label": "Score nucleotide bins in a directory",
            "doc": "Supply a directory of matching nucleotide FASTA files and a new output path. The minimal example assumes a visible preconfigured v3 database. Check the TSV and compare assembly columns against the input FASTA.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "files"
              },
              {
                "input": "genes"
              },
              {
                "input": "resume"
              },
              {
                "input": "db_file"
              },
              {
                "input": "threads"
              },
              {
                "input": "ttable"
              },
              {
                "input": "debug_cos"
              },
              {
                "input": "vectors"
              },
              {
                "input": "stdout_table"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a directory of matching nucleotide FASTA files and a new output path. The minimal example assumes a visible preconfigured v3 database. Check the TSV and compare assembly columns against the input FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  }
                ]
              },
              {
                "key": "reference",
                "doc": "Provide the compatible reference file for this run and two workers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "db_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "CheckM2_database/uniref100.KO.1.dmnd"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "translation",
                "doc": "Use table 11 and inspect the enriched output and feature vectors.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "ttable"
                    },
                    "value": 11
                  },
                  {
                    "ref": {
                      "input": "debug_cos"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "vectors"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stdout_table"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assembled-directory",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "directory"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "genes"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genes"
                              },
                              "value": false
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "resume"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "resume"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache",
              "assembly",
              "cosine",
              "features"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "assembled-files",
            "label": "Score selected assemblies",
            "doc": "Select plain or gzip-compressed bins with distinct basenames. No input suffix filter is needed in list mode. Read one row per processed bin and compare its name to the original input file.",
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
                "input": "out_dir"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "genes"
              },
              {
                "input": "resume"
              },
              {
                "input": "extension"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "out_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select plain or gzip-compressed bins with distinct basenames. No input suffix filter is needed in list mode. Read one row per processed bin and compare its name to the original input file.",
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
                        "location": "alpha.fna"
                      },
                      {
                        "class": "File",
                        "location": "beta.fna.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  }
                ]
              },
              {
                "key": "ignore-suffix",
                "doc": "The list branch normalizes the selected filenames even when a different directory suffix was supplied.",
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
                        "location": "alpha.fna"
                      },
                      {
                        "class": "File",
                        "location": "beta.fna.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "extension"
                    },
                    "value": ".unused"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assembled-files",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "genes"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genes"
                              },
                              "value": false
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "resume"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "resume"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache",
              "assembly"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "protein-directory",
            "label": "Score a directory of predicted proteins",
            "doc": "Use one directory of plain protein FASTA bins, --genes and a matching suffix. For the shown .faa files set --extension .faa. Read quality scores and keep the supplied proteins to interpret the result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "genes"
              },
              {
                "input": "extension"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "files"
              },
              {
                "input": "resume"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "genes"
              },
              {
                "input": "extension"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one directory of plain protein FASTA bins, --genes and a matching suffix. For the shown .faa files set --extension .faa. Read quality scores and keep the supplied proteins to interpret the result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "proteins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "extension"
                    },
                    "value": ".faa"
                  }
                ]
              },
              {
                "key": "silent",
                "doc": "Limit log messages while retaining the report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "proteins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "extension"
                    },
                    "value": ".faa"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-protein-directory",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "directory"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "genes"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genes"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "resume"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "resume"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "protein-files",
            "label": "Score selected protein files",
            "doc": "Supply one or more individual protein FASTA files and enable --genes. The example includes one gzip-compressed file. A configured reference is needed. The report lacks nucleotide assembly metrics.",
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
                "input": "out_dir"
              },
              {
                "input": "genes"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "resume"
              },
              {
                "input": "lowmem"
              },
              {
                "input": "tmpdir"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "genes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one or more individual protein FASTA files and enable --genes. The example includes one gzip-compressed file. A configured reference is needed. The report lacks nucleotide assembly metrics.",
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
                        "location": "alpha.faa"
                      },
                      {
                        "class": "File",
                        "location": "beta.faa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "scratch",
                "doc": "Use low-memory search and the job's current directory as writable temporary storage.",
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
                        "location": "alpha.faa"
                      },
                      {
                        "class": "File",
                        "location": "beta.faa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "lowmem"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tmpdir"
                    },
                    "value": "."
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-protein-files",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "genes"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genes"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "resume"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "resume"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "resume",
            "label": "Regenerate a report from retained intermediates",
            "doc": "Supply the matching bin inputs and a writable copy of the earlier tree at prior-run in the job directory, or a persistent path mounted inside the job. Read the regenerated quality_report.tsv. Compare the input identities, cached proteins and search results against the original run. The CWL output list can include feature files inherited from that run even when --dbg_vectors was omitted.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "files"
              },
              {
                "input": "debug"
              },
              {
                "input": "force"
              },
              {
                "input": "cleanup"
              },
              {
                "input": "both_models"
              },
              {
                "input": "vectors"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "resume"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the matching bin inputs and a writable copy of the earlier tree at prior-run in the job directory, or a persistent path mounted inside the job. Read the regenerated quality_report.tsv. Compare the input identities, cached proteins and search results against the original run. The CWL output list can include feature files inherited from that run even when --dbg_vectors was omitted.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "prior-run"
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "logged",
                "doc": "Request debug logs while using the prepared, writable run directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "prior-run"
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "keep-other-files",
                "doc": "Use a copy. Resume takes precedence over force. After a successful report, requested cleanup removes just the two intermediate directories.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "prior-run"
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cleanup"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "both_models"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "refresh-vectors",
                "doc": "Write current feature chunks in the disposable copy. Compare the resulting file list with the earlier run to identify retained chunks.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "prior-run"
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "vectors"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-resume",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "resume"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "resume"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache",
              "features"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "general-model",
            "label": "Report the general-model estimate",
            "doc": "Read Completeness_General and Contamination. Supply the indicated bin files or directory, output path and a configured reference.",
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
                "input": "out_dir"
              },
              {
                "input": "general"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "general"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read Completeness_General and Contamination. Supply the indicated bin files or directory, output path and a configured reference.",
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
                        "location": "alpha.fna"
                      },
                      {
                        "class": "File",
                        "location": "beta.fna.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "general"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-general-model",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "general"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "general"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "specific-model",
            "label": "Report the specific-model estimate",
            "doc": "Read Completeness_Specific and Contamination. Supply the indicated bin files or directory, output path and a configured reference.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "genes"
              },
              {
                "input": "extension"
              },
              {
                "input": "specific"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "genes"
              },
              {
                "input": "extension"
              },
              {
                "input": "specific"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read Completeness_Specific and Contamination. Supply the indicated bin files or directory, output path and a configured reference.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "proteins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "extension"
                    },
                    "value": ".faa"
                  },
                  {
                    "ref": {
                      "input": "specific"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-specific-model",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "specific"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "specific"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "compare-models",
            "label": "Compare both completeness estimates",
            "doc": "Read Completeness_General, Completeness_Specific, Completeness_Model_Used and Additional_Notes together. Supply the indicated bin files or directory, output path and a configured reference.",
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
                "input": "out_dir"
              },
              {
                "input": "genes"
              },
              {
                "input": "both_models"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "genes"
              },
              {
                "input": "both_models"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read Completeness_General, Completeness_Specific, Completeness_Model_Used and Additional_Notes together. Supply the indicated bin files or directory, output path and a configured reference.",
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
                        "location": "alpha.faa"
                      },
                      {
                        "class": "File",
                        "location": "beta.faa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "both_models"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compare-models",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "both_models"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "both_models"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "print-table",
            "label": "Print the table and retain the TSV",
            "doc": "Add human-readable stdout output while still writing the tab-separated report. Parse the file for downstream use.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "stdout_table"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "files"
              },
              {
                "input": "resume"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "stdout_table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Add human-readable stdout output while still writing the tab-separated report. Parse the file for downstream use.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "stdout_table"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-print-table",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "stdout_table"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "stdout_table"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "resume"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "resume"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "show-cosine",
            "label": "Inspect model-feature similarity",
            "doc": "Read Cosine_Similarity in the report and compare it with the chosen model label.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "debug_cos"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "files"
              },
              {
                "input": "resume"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "debug_cos"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read Cosine_Similarity in the report and compare it with the chosen model label.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "debug_cos"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-show-cosine",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "debug_cos"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "debug_cos"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "resume"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "resume"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache",
              "cosine"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "export-features",
            "label": "Save the model input table",
            "doc": "Read feature_vectors_1.pkl and any later numbered chunks alongside the report and the run log.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "vectors"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "files"
              },
              {
                "input": "resume"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "vectors"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read feature_vectors_1.pkl and any later numbered chunks alongside the report and the run log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "vectors"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-export-features",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "vectors"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "vectors"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "resume"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "resume"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache",
              "features"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "report-without-caches",
            "label": "Keep the report and remove intermediates",
            "doc": "Request cleanup on a fresh disposable run. The TSV and log remain. The removed directories cannot subsequently supply a resume run.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "cleanup"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "files"
              },
              {
                "input": "resume"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "cleanup"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request cleanup on a fresh disposable run. The TSV and log remain. The removed directories cannot subsequently supply a resume run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "cleanup"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-report-without-caches",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "cleanup"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "cleanup"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "resume"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "resume"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "replace-disposable",
            "label": "Replace an explicitly disposable run",
            "doc": "Use --force only with a dedicated disposable destination. File deletion can precede validation of a new model or database option. The example directory replace-me may be cleared.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "force"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "files"
              },
              {
                "input": "resume"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "force"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --force only with a dedicated disposable destination. File deletion can precede validation of a new model or database option. The example directory replace-me may be cleared.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "replace-me"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-replace-disposable",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "force"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "force"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "resume"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "resume"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Trace a quality run",
            "doc": "Enable CheckM2 debug logging. Read checkm2.log and stderr for resolved inputs and search settings. Other native libraries can also write progress.",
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
                "input": "out_dir"
              },
              {
                "input": "genes"
              },
              {
                "input": "debug"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "quiet"
              },
              {
                "input": "lowmem"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "genes"
              },
              {
                "input": "debug"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable CheckM2 debug logging. Read checkm2.log and stderr for resolved inputs and search settings. Other native libraries can also write progress.",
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
                        "location": "alpha.faa"
                      },
                      {
                        "class": "File",
                        "location": "beta.faa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "priority",
                "doc": "Debug logging still takes effect when quiet is also present.",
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
                        "location": "alpha.faa"
                      },
                      {
                        "class": "File",
                        "location": "beta.faa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "lowmem"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-diagnostics",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "help"
                                  },
                                  "value": false
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "version"
                                  },
                                  "value": false
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directory"
                              }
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
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out_dir"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out_dir"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "debug"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "debug"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-log",
              "report",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stage progress may be printed here. --stdout adds a human-formatted table after writing quality_report.tsv.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress logging, missing resources, permission failures and input diagnostics are written here. A failed run may already have created files or cleared the destination.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "report",
            "label": "Tab-separated bin scores",
            "doc": "Read quality_report.tsv in the output directory. Name identifies a bin. Completeness and Contamination are model estimates in percent. Automatic mode names its chosen model. The general, specific or both options change the completeness columns. Additional_Notes may flag substantial disagreement. Return to the source bins, proteins and per-query hits to interpret a result.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "assembly",
            "label": "Assembly columns and Contig_N50",
            "doc": "Fresh nucleotide runs add the table used, coding density, Contig_N50, mean gene length, total bp, GC fraction, coding sequences, contig count and longest contig. This release computes Contig_N50 as the integer median of lengths weighted by their own lengths. At an exact half split it can average two lengths. For raw lengths 6000, 3000 and 3000 it reports 4500 bp; the first descending length that reaches half is 6000 bp. Check the original FASTA contig lengths. Protein and resumed reports omit these columns.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "genes"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "genes"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "resume"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "resume"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "run-log",
            "label": "Run log",
            "doc": "Read checkm2.log under the output directory. On resume it retains older messages and appends those emitted by this invocation. Record the previous file size or use the new run's starting timestamp to locate its messages. Quiet mode can suppress progress. Early argument and destination errors can precede log creation.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "cache",
            "label": "Protein and search files",
            "doc": "protein_files/ and diamond_output/ contain the intermediate sequences and DIAMOND_RESULTS*.tsv tables. Protein-input copies may lack a filename extension. Check the file list, sample names and origin before resuming. A successful cleanup removes both directories.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ]
          },
          {
            "key": "features",
            "label": "New or retained feature-vector files",
            "doc": "With --dbg_vectors the program writes numbered feature_vectors_*.pkl chunks for the current bins, up to 250 bins per chunk. When resuming, CWL also collects matching files left in the run directory. Compare their names and checksums with the earlier run before attributing them to this invocation.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "vectors"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "vectors"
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
                        "input": "resume"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "resume"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cosine",
            "label": "Cosine similarity column",
            "doc": "With --dbg_cos, read Cosine_Similarity in quality_report.tsv. The test bin alpha yielded 0.08 with the artificial reference. This is a rounded model-feature similarity, distinct from either percentage.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/predict-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/predictQuality.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/resume-collection-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "debug_cos"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "debug_cos"
                  },
                  "value": true
                }
              ]
            }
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
      "label": "Inspect or prepare the CheckM2 reference",
      "doc": "Choose one action: show the configured path, register an existing compatible file, or download database v3 into persistent storage. A read-only runtime can accept the file via the per-run --database_path option on predict or testrun.",
      "baseCommand": [
        "taf-checkm2",
        "checkm2",
        "database"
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
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the accepted spellings and usage of this CheckM2 command.\nValue: A switch without a value. The short spelling is -h.\nIf omitted: The command continues to its selected action.\nConditions: No bin, database or output directory is needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Show the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the installed CheckM2 program version and exit.\nValue: A switch without a value.\nIf omitted: No version line is requested.\nConditions: The subcommand accepts this query without its ordinary inputs. The host has a separate packaging version.\nExample: Enable --version to read 1.1.0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "debug",
          "label": "Include debug logs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--debug"
          },
          "doc": "Purpose: Include configuration, progress details and numerical-library diagnostics where emitted.\nValue: A switch without a value.\nIf omitted: Ordinary INFO messages are enabled unless --quiet is set.\nConditions: Put it after the subcommand. In this release --debug takes priority over --quiet.\nExample: Enable --debug for a diagnostic run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "quiet",
          "label": "Limit logging to errors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress INFO and WARNING messages from CheckM2's configured logger.\nValue: A switch without a value.\nIf omitted: Ordinary INFO messages are shown.\nConditions: Direct stdout writes and library messages can still appear. A simultaneous --debug takes precedence.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          }
        },
        {
          "id": "lowmem",
          "label": "Accepted memory flag",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--lowmem"
          },
          "doc": "Purpose: Accept the shared --lowmem option. This subcommand performs no bin search and has no DIAMOND block size to change.\nValue: A switch without a value.\nIf omitted: Database selection and storage behavior are the same.\nConditions: Only the predict and testrun search paths use this switch to change memory behavior.\nExample: Enable --lowmem with --current to query the same configured path.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lowmem"
          }
        },
        {
          "id": "download",
          "label": "Download the versioned database",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--download"
          },
          "doc": "Purpose: Retrieve and extract the compatible DIAMOND reference into the chosen storage root.\nValue: A switch without a value.\nIf omitted: The command needs another action, such as --current.\nConditions: Select one action. Requires network and sufficient persistent, writable storage. The default path update also requires a writable internal location file.\nExample: Enable --download and set --path db-storage for a persistent download.",
          "taffish:cli": {
            "origin": "local",
            "long": "--download"
          }
        },
        {
          "id": "location",
          "label": "Register an existing database",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--setdblocation",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Validate an existing reference then save its absolute path in CheckM2's internal configuration.\nValue: An existing CheckM2 database File visible to the running package.\nIf omitted: No path is registered. Choose another database action.\nConditions: The internal diamond_path.json must be writable and persist across runs for registration to be useful. A read-only or ephemeral image can instead consume an explicit run path. With --no_write_json_db, this action logs an error without updating the path.\nExample: Select the existing CheckM2_database/uniref100.KO.1.dmnd.",
          "taffish:cli": {
            "origin": "local",
            "long": "--setdblocation"
          }
        },
        {
          "id": "current",
          "label": "Show selected database location",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--current"
          },
          "doc": "Purpose: Ask CheckM2 which database path it would use from the current environment or saved configuration.\nValue: A switch without a value.\nIf omitted: Select --download or --setdblocation instead.\nConditions: An available location is logged at INFO on stderr. --quiet can hide a successful answer. This query does not check the reference contents.\nExample: Enable --current with an already configured reference.",
          "taffish:cli": {
            "origin": "local",
            "long": "--current"
          }
        },
        {
          "id": "root",
          "label": "Storage root for a download",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 9,
            "prefix": "--path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Place the CheckM2_database subdirectory under the named root.\nValue: A writable directory path, which the downloader may create.\nIf omitted: The download path is the running process's home directory followed by databases.\nConditions: Used by --download. For persistence use a directory backed by the host and visible inside this run.\nExample: Supply db-storage with --download.",
          "taffish:cli": {
            "origin": "local",
            "long": "--path"
          }
        },
        {
          "id": "no_write",
          "label": "Leave the internal path file alone",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--no_write_json_db"
          },
          "doc": "Purpose: Download without recording the new location in CheckM2's internal JSON.\nValue: A switch without a value.\nIf omitted: A successful download normally attempts to update the internal path.\nConditions: Use the downloaded database via an explicit path or a visible CHECKM2DB setting afterward. Combining this flag with --setdblocation reports that registration cannot proceed.\nExample: Enable --no_write_json_db when downloading into db-storage.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_write_json_db"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Status logging uses stderr. A downloader may produce its own progress output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "downloaded_reference",
          "label": "Database file below an explicit local root",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Database file below an explicit local root matched at the job root or under one immediate subdirectory.",
          "outputBinding": {
            "glob": [
              "CheckM2_database/uniref100.KO.1.dmnd",
              "*/CheckM2_database/uniref100.KO.1.dmnd"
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
          "doc": "Status logging uses stderr. A downloader may produce its own progress output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The current path is an INFO line on stderr. Missing databases, invalid digests and incompatible actions are diagnosed here."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects the reference below CheckM2_database at the job root or one immediate subdirectory. Use a dedicated job directory. Default home-relative, deeper or external files and the internal saved-path JSON need separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Checked configured and missing paths, quiet/debug logging, invalid input digest, mutually exclusive actions and suppressed registration. No production reference was downloaded; no real configuration was changed."
          ],
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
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
                "input": "version"
              },
              {
                "input": "debug"
              },
              {
                "input": "quiet"
              },
              {
                "input": "lowmem"
              },
              {
                "input": "download"
              },
              {
                "input": "location"
              },
              {
                "input": "current"
              },
              {
                "input": "root"
              },
              {
                "input": "no_write"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "action-required",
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
                        "input": "download"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "download"
                      },
                      "value": true
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "location"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "current"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "current"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Choose a native database action.",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "download-or-location",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "download"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "download"
                        },
                        "value": true
                      }
                    ]
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "location"
                    }
                  }
                ]
              }
            },
            "doc": "Database actions belong to one native mutually exclusive group.",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "download-or-current",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "download"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "download"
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
                          "input": "current"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "current"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Database actions belong to one native mutually exclusive group.",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "location-or-current",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "location"
                    }
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "current"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "current"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Database actions belong to one native mutually exclusive group.",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "read-help",
            "label": "Read command help",
            "doc": "Read the accepted arguments for this subcommand on stdout.",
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
                "doc": "Read the accepted arguments for this subcommand on stdout.",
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
                "key": "select-read-help",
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
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select --help alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "read-version",
            "label": "Read the upstream version",
            "doc": "Read CheckM2 1.1.0 on stdout without running an analysis.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read CheckM2 1.1.0 on stdout without running an analysis.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-read-version",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "version"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit --help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "current",
            "label": "Find the configured reference",
            "doc": "Read the selected path on stderr. Without a configured reference this command returns an error. No input bin or data transfer is needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "current"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              },
              {
                "input": "lowmem"
              }
            ],
            "common": [
              {
                "input": "current"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the selected path on stderr. Without a configured reference this command returns an error. No input bin or data transfer is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "current"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "quiet",
                "doc": "A configured path with quiet logging can yield empty output and exit zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "current"
                    },
                    "value": true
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
                "key": "debug",
                "doc": "Debug takes precedence over quiet.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "current"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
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
                "key": "shared-flag",
                "doc": "The shared memory switch has no search to change on this query.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "current"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "lowmem"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-current",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "current"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "current"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "path-report"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "register",
            "label": "Register a verified local database",
            "doc": "Provide the existing reference in a persistent writable CheckM2 installation. The package verifies the file before writing its absolute path. In a job runner use a durable path, since temporary CWL input staging can disappear after the job.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "location"
              },
              {
                "input": "no_write"
              }
            ],
            "common": [
              {
                "input": "location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the existing reference in a persistent writable CheckM2 installation. The package verifies the file before writing its absolute path. In a job runner use a durable path, since temporary CWL input staging can disappear after the job.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "location"
                    },
                    "value": {
                      "class": "File",
                      "location": "CheckM2_database/uniref100.KO.1.dmnd"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-register",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "location"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "no_write"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_write"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "saved"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "suppress-register",
            "label": "Recognize a suppressed registration",
            "doc": "An explicit set action together with --no_write_json_db logs an error and returns zero without changing the configuration. To register successfully use the register task.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "location"
              },
              {
                "input": "no_write"
              }
            ],
            "common": [
              {
                "input": "location"
              },
              {
                "input": "no_write"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "An explicit set action together with --no_write_json_db logs an error and returns zero without changing the configuration. To register successfully use the register task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "location"
                    },
                    "value": {
                      "class": "File",
                      "location": "CheckM2_database/uniref100.KO.1.dmnd"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_write"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-suppress-register",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "location"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "no_write"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_write"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "download",
            "label": "Download and register database v3",
            "doc": "Use network access and writable persistent storage. With no --path the root is the runtime user's home/databases. Check the reference and any internal setting after completion. This operation received source and binding checks only.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "download"
              },
              {
                "input": "no_write"
              },
              {
                "input": "root"
              }
            ],
            "common": [
              {
                "input": "download"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use network access and writable persistent storage. With no --path the root is the runtime user's home/databases. Check the reference and any internal setting after completion. This operation received source and binding checks only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "download"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "destination",
                "doc": "Use a dedicated persistent directory and allow the internal path update.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "download"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "root"
                    },
                    "value": "db-storage"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-download",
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
                            "input": "download"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "download"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "no_write"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_write"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "saved",
              "reference"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "download-external",
            "label": "Download for a read-only installation",
            "doc": "Use a persistent writable storage root and --no_write_json_db. Use its v3 file with future per-run paths. Requires network access and storage. Downloads were not executed in offline tests.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "download"
              },
              {
                "input": "root"
              },
              {
                "input": "no_write"
              }
            ],
            "common": [
              {
                "input": "download"
              },
              {
                "input": "root"
              },
              {
                "input": "no_write"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a persistent writable storage root and --no_write_json_db. Use its v3 file with future per-run paths. Requires network access and storage. Downloads were not executed in offline tests.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "download"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "root"
                    },
                    "value": "db-storage"
                  },
                  {
                    "ref": {
                      "input": "no_write"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-download-external",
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
                            "input": "download"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "download"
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
                            "input": "no_write"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_write"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reference"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Status logging uses stderr. A downloader may produce its own progress output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The current path is an INFO line on stderr. Missing databases, invalid digests and incompatible actions are diagnosed here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "path-report",
            "label": "Current location in the log",
            "doc": "Read the INFO message on stderr for the current database location. With --quiet a successful query may print nothing. This path query does not validate its contents.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "saved",
            "label": "Internal path setting",
            "doc": "On a successful registration or ordinary download the installed package's version/diamond_path.json may record the absolute path. An ephemeral container can lose this change. A usable database must remain visible at that path.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "reference",
            "label": "Reference database artifact",
            "doc": "Under the requested root, CheckM2 expects CheckM2_database/uniref100.KO.1.dmnd. Compare the downloaded file with the v3 SHA-256 1b86ef3eac0813c1853f53182c17657045e3763d66f384ec95747261a63ae46f. Verify actual file contents and stored location.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/database-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/fileManager.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/versionControl.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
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
      "id": "#testrun",
      "class": "CommandLineTool",
      "label": "Check the packaged test genomes",
      "doc": "Run the bundled self-test after preparing a compatible database. The program checks the three shipped files, computes a temporary quality report and prints its first five columns if more than one row is available. It does not compare per-bin predictions with a table of expected values.",
      "baseCommand": [
        "taf-checkm2",
        "checkm2",
        "testrun"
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
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the accepted spellings and usage of this CheckM2 command.\nValue: A switch without a value. The short spelling is -h.\nIf omitted: The command continues to its selected action.\nConditions: No bin, database or output directory is needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Show the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the installed CheckM2 program version and exit.\nValue: A switch without a value.\nIf omitted: No version line is requested.\nConditions: The subcommand accepts this query without its ordinary inputs. The host has a separate packaging version.\nExample: Enable --version to read 1.1.0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "debug",
          "label": "Include debug logs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--debug"
          },
          "doc": "Purpose: Include configuration, progress details and numerical-library diagnostics where emitted.\nValue: A switch without a value.\nIf omitted: Ordinary INFO messages are enabled unless --quiet is set.\nConditions: Put it after the subcommand. In this release --debug takes priority over --quiet.\nExample: Enable --debug for a diagnostic run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "quiet",
          "label": "Limit logging to errors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress INFO and WARNING messages from CheckM2's configured logger.\nValue: A switch without a value.\nIf omitted: Ordinary INFO messages are shown.\nConditions: Direct stdout writes and library messages can still appear. A simultaneous --debug takes precedence.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          }
        },
        {
          "id": "lowmem",
          "label": "Reduce search memory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--lowmem"
          },
          "doc": "Purpose: Use a smaller DIAMOND block size for the CheckM2 search.\nValue: A switch without a value.\nIf omitted: The search requests a block size of 2.\nConditions: Low-memory mode requests 0.5 and may take longer. Cached searches are not repeated.\nExample: Enable --lowmem.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lowmem"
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
            "position": 6,
            "prefix": "--threads"
          },
          "doc": "Purpose: Choose the CPU worker count for this run.\nValue: A positive whole number of threads.\nIf omitted: The native default is one.\nConditions: Zero and negative integers are accepted by the argument parser but cannot provide a working analysis pool. Respect the job's CPU allocation.\nExample: Supply 2 threads.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "db_file",
          "label": "Database for this run",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--database_path",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the named DIAMOND reference for this invocation and check its digest.\nValue: An existing, readable CheckM2 database file. The packaging specifies database v3, DOI 10.5281/zenodo.14897628.\nIf omitted: The program looks for an existing CHECKM2DB path and then its internal saved location.\nConditions: The file must be visible inside the container. Passing a path does not update the saved setting. A bad digest or a missing file can end the run.\nExample: Use CheckM2_database/uniref100.KO.1.dmnd from the verified resource.",
          "taffish:cli": {
            "origin": "local",
            "long": "--database_path"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "On success read the displayed rows from the temporary report and the pipeline progress.",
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
          "doc": "On success read the displayed rows from the temporary report and the pipeline progress."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read checksum status, missing-database diagnostics and the test conclusion. A run that has too few result rows logs an error without an explicit nonzero exit in this code path."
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
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The fixed image verified its bundled test genome checksums. Its no-database and missing explicit reference errors were observed. A full positive production-reference test was not executed."
          ],
          "evidence": "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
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
                "input": "version"
              },
              {
                "input": "debug"
              },
              {
                "input": "quiet"
              },
              {
                "input": "lowmem"
              },
              {
                "input": "threads"
              },
              {
                "input": "db_file"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "read-help",
            "label": "Read command help",
            "doc": "Read the accepted arguments for this subcommand on stdout.",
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
                "doc": "Read the accepted arguments for this subcommand on stdout.",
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
                "key": "select-read-help",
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
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select --help alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "read-version",
            "label": "Read the upstream version",
            "doc": "Read CheckM2 1.1.0 on stdout without running an analysis.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read CheckM2 1.1.0 on stdout without running an analysis.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-read-version",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "version"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit --help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "configured",
            "label": "Exercise the configured reference",
            "doc": "Run on the three bundled genomes using the environment or stored location. The example assumes a visible v3 database. Read the displayed rows and test conclusion. The checksum and missing-database boundary were tested locally.",
            "kind": "analysis",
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
                "input": "version"
              },
              {
                "input": "db_file"
              },
              {
                "input": "threads"
              },
              {
                "input": "lowmem"
              },
              {
                "input": "debug"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run on the three bundled genomes using the environment or stored location. The example assumes a visible v3 database. Read the displayed rows and test conclusion. The checksum and missing-database boundary were tested locally.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              },
              {
                "key": "resources",
                "doc": "Request two workers and lower the DIAMOND block size.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "lowmem"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "logging",
                "doc": "Inspect debug progress even with quiet present.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-configured",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "db_file"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "self-test"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "explicit",
            "label": "Exercise a particular reference file",
            "doc": "Provide a separately prepared v3 file for this test run. The command verifies the bundled genomes and the supplied file. A full production-reference self-test remains unverified.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_file"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "db_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a separately prepared v3 file for this test run. The command verifies the bundled genomes and the supplied file. A full production-reference self-test remains unverified.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "CheckM2_database/uniref100.KO.1.dmnd"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-explicit",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
                  "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "self-test"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "On success read the displayed rows from the temporary report and the pipeline progress.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read checksum status, missing-database diagnostics and the test conclusion. A run that has too few result rows logs an error without an explicit nonzero exit in this code path.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "self-test",
            "label": "Displayed test rows and temporary files",
            "doc": "A passing run shows the first five columns for its test genomes on stdout. Its internally created output directory is temporary. Confirm both the result rows and the completion message.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/distribution-01/testrun-help/stdout",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/source/upstream/checkm2/main.py",
              "../../../../../../logs/bio/tools/checkm2/1.1.0-r1/rev-1/native-check-01/result.json"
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
