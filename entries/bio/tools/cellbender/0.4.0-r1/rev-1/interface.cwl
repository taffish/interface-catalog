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
  "taffish:entryBasis": "The wrapping tag supplies host help, version and compile preview. The installed upstream root lists one owned subcommand, remove-background. Supporting libraries and the packaging smoke helper have no additional form here.",
  "taffish:app": {
    "repository": "https://github.com/taffish/cellbender",
    "name": "cellbender",
    "version": "0.4.0-r1",
    "command": "taf-cellbender"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a CellBender operation",
      "doc": "Read the tagged wrapper help, then select the native root for upstream help or remove-background to clean a count matrix.",
      "baseCommand": [
        "taf-cellbender",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the host response here.",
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
          "doc": "Read the host response here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A host error is reported on standard error."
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
          "date": "2026-11-25",
          "scope": [
            "Read the tagged wrapper help, then select the native root for upstream help or remove-background to clean a count matrix.."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The actual tagged host launcher printed this exact help text."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/host-help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#cellbender",
            "#remove-background"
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
            "label": "Choose a CellBender operation",
            "doc": "Read the tagged wrapper help, then select the native root for upstream help or remove-background to clean a count matrix.",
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
                "doc": "Read the tagged wrapper help, then select the native root for upstream help or remove-background to clean a count matrix.",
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
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/host-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the host response here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/host-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A host error is reported on standard error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/host-help/stdout"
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
      "label": "Read the wrapper version",
      "doc": "Use the host version query to report package 0.4.0-r1 and the packaging repository; upstream identity is available through the native root.",
      "baseCommand": [
        "taf-cellbender",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the host response here.",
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
          "doc": "Read the host response here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A host error is reported on standard error."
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
          "date": "2026-11-25",
          "scope": [
            "Use the host version query to report package 0.4.0-r1 and the packaging repository; upstream identity is available through the native root.."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The actual tagged host launcher returned the wrapping revision."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/host-version/stdout"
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
            "label": "Read the wrapper version",
            "doc": "Use the host version query to report package 0.4.0-r1 and the packaging repository; upstream identity is available through the native root.",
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
                "doc": "Use the host version query to report package 0.4.0-r1 and the packaging repository; upstream identity is available through the native root.",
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
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/host-version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the host response here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/host-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A host error is reported on standard error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/host-version/stdout"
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
      "doc": "Use the standalone --compile query to print the default generated shell. In a terminal append cellbender remove-background and its arguments to preview that call. Running the preview itself writes no matrix.",
      "baseCommand": [
        "taf-cellbender",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the host response here.",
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
          "doc": "Read the host response here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A host error is reported on standard error."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The zero-argument preview is modeled. Additional native words can be appended to --compile in a terminal."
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
          "date": "2026-11-25",
          "scope": [
            "Use the standalone --compile query to print the default generated shell."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The actual launcher and compiler printed the Docker command for the preview."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/docker-default/stdout"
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
            "doc": "Use the standalone --compile query to print the default generated shell. In a terminal append cellbender remove-background and its arguments to preview that call. Running the preview itself writes no matrix.",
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
                "doc": "Use the standalone --compile query to print the default generated shell. In a terminal append cellbender remove-background and its arguments to preview that call. Running the preview itself writes no matrix.",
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
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/docker-default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the host response here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A host error is reported on standard error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/host-01/docker-default/stdout"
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
      "id": "#cellbender",
      "class": "CommandLineTool",
      "label": "Browse upstream CellBender",
      "doc": "The native menu lists remove-background as its only analysis subcommand. A bare native invocation also prints this menu. The upstream version query returns 0.4.0.",
      "baseCommand": [
        "taf-cellbender",
        "cellbender"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the upstream menu",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: List the subcommand and upstream switches.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream software version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the installed CellBender version.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The upstream menu or version is printed here.",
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
          "doc": "The upstream menu or version is printed here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Import or parser diagnostics are sent to standard error."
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
          "date": "2026-11-25",
          "scope": [
            "The native menu lists remove-background as its only analysis subcommand."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/menu/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The fixed CPU image returned the native menu and upstream software version."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/result.json"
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
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the upstream menu",
            "doc": "List the subcommand and upstream switches. Read standard output.",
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
                "input": "version"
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
                "doc": "List the subcommand and upstream switches. Read standard output.",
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
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/menu/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/upstream-version/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/menu/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/upstream-version/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream software version",
            "doc": "Read the installed CellBender version. The native value is 0.4.0.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "version"
              },
              {
                "input": "help"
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
                "doc": "Read the installed CellBender version. The native value is 0.4.0.",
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
                "key": "select-version",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": true
                    },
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/menu/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/upstream-version/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/menu/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/upstream-version/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "menu",
            "label": "Read the default native menu",
            "doc": "With no native options see the menu and proceed to remove-background. No count matrix is needed.",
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
                "input": "version"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "With no native options see the menu and proceed to remove-background. No count matrix is needed.",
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/menu/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/upstream-version/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/menu/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/upstream-version/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The upstream menu or version is printed here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/menu/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/upstream-version/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Import or parser diagnostics are sent to standard error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/menu/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/upstream-version/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/package/docs/help.md"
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
      "id": "#remove-background",
      "class": "CommandLineTool",
      "label": "Remove background counts from raw droplets",
      "doc": "Remove ambient and barcode-swapping background from an unfiltered droplet count matrix. Pass the explicit native selector cellbender remove-background to the host wrapper. Choose a file or a complete MTX directory. When an outer CWL runner launches the package container, make the staged input directory and the source of any staged links readable at the same absolute paths inside that container. Its default working-directory mount can leave a separately staged input inaccessible. Keep the output directory writable. Numeric FPR targets work with the default MCKP estimator. The literal cohort passes parsing but the default MCKP estimator fails during numeric multiplication in this release. With map and cohort the CPU test produced matrices. Fresh naive stops before a checkpoint is available and simple fails while reading empty_UMI_threshold. PRq and PRmu request CUDA internally and fail in the CPU image. PRmu_gene reaches a similar CUDA path in source. Sources and synthetic CPU output checks are in the verification records. GPU results and large-sample scientific performance remain untested.",
      "baseCommand": [
        "taf-cellbender",
        "cellbender",
        "remove-background"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the analysis options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the remove-background parser's option table and exit.\nValue: A switch without a value, also spelled -h.\nIf omitted: Parse an analysis request.\nConditions: Use this query alone. The two required analysis paths are unnecessary.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "input_file",
          "label": "Raw droplet count file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the unfiltered matrix, including empty droplets used to estimate background.\nValue: One Cell Ranger v2/v3 .h5, Drop-seq DGE .txt or .txt.gz, BD Rhapsody MolsPerCell .csv or .csv.gz, .h5ad, .loom or SciPy sparse .npz.\nIf omitted: An analysis requires the file or MTX directory input.\nConditions: Drop-seq text is feature-by-barcode; Rhapsody text and NPZ are barcode-by-feature. NPZ needs row_index.npy (barcodes) and col_index.npy (features) beside it. In AnnData, counts in layers['counts'] take precedence over X; layers['spliced'] is used when X is absent. Use integer counts from all droplets.\nExample: Use raw_feature_bc_matrix.h5. For NPZ, see the complete companion-file example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--input"
          }
        },
        {
          "id": "input_dir",
          "label": "Raw Cell Ranger MTX directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read sparse counts and both axes together from a Cell Ranger matrix directory.\nValue: One directory with barcodes.tsv, genes.tsv and matrix.mtx for v2, or barcodes.tsv.gz, features.tsv.gz and matrix.mtx.gz for v3.\nIf omitted: An analysis requires the directory or a supported single-file input.\nConditions: The reader selects v3 when features.tsv.gz exists. Stage the whole directory and preserve the exact filenames. Supply this field alone for --input.\nExample: Select raw_feature_bc_matrix, containing all three v3 gzip files.",
          "taffish:cli": {
            "origin": "local",
            "long": "--input"
          }
        },
        {
          "id": "output",
          "label": "Output H5 path and result stem",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the full denoised matrix and the stem for its filtered matrix, metrics and report.\nValue: One output filename ending in .h5, optionally in an existing writable directory.\nIf omitted: Analysis cannot proceed without an output name.\nConditions: Use a separate writable destination from the raw input. Existing outputs and the stem's log can be replaced. With multiple FPRs each matrix filename gains _FPR_<value> and the unsuffixed H5 is not produced.\nExample: clean.h5 writes clean.h5 for a single FPR and clean_filtered.h5 for called cells.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          }
        },
        {
          "id": "cuda",
          "label": "Run inference on a CUDA device",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--cuda"
          },
          "doc": "Purpose: Ask PyTorch to use a visible CUDA device for inference.\nValue: A switch without a value.\nIf omitted: Inference uses CPU even if a GPU is visible.\nConditions: The wrapper must expose a device on native Linux x86_64. TAFFISH_CELLBENDER_GPU=1 requests it; auto detects a local NVIDIA installation. The ARM64 image is CPU-only. With no CUDA device this flag fails validation.\nExample: Enable --cuda on a prepared x86_64 NVIDIA host.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cuda"
          }
        },
        {
          "id": "checkpoint_path",
          "label": "Writable checkpoint path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--checkpoint",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set where training can save or reopen its model state and posterior.\nValue: A path for a CellBender checkpoint tarball in a writable location.\nIf omitted: Look for ckpt.tar.gz in the job directory and use that name for checkpoints.\nConditions: An existing compatible checkpoint can resume automatically. Keep the same input bytes, path and training settings. Work in a fresh directory for a fresh fit. For resumed or extended training use a writable private copy and retain it after the job.\nExample: trial.tar.gz in the current writable directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--checkpoint"
          }
        },
        {
          "id": "checkpoint_file",
          "label": "Existing checkpoint with a saved posterior",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--checkpoint",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use a matching, already populated checkpoint to recompute outputs for the same raw input.\nValue: One trusted checkpoint from your earlier CellBender run, supplied as an existing File.\nIf omitted: Without an explicit path the native lookup uses ckpt.tar.gz in the job directory.\nConditions: Use the original input path and training settings. CWL staging can change an absolute input path and thus the native workflow hash. A read-only checkpoint is appropriate only when no further training or posterior save is needed. To update a checkpoint use the writable-path field.\nExample: Select ckpt.tar.gz from the first run and choose a new output stem.",
          "taffish:cli": {
            "origin": "local",
            "long": "--checkpoint"
          }
        },
        {
          "id": "force_checkpoint",
          "label": "Use a checkpoint despite a workflow-hash mismatch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--force-use-checkpoint"
          },
          "doc": "Purpose: Request loading of checkpoint members even when the normal code-and-arguments check does not match.\nValue: A switch without a value.\nIf omitted: Use the native workflow hash to check whether a checkpoint can resume.\nConditions: Only use a trusted checkpoint whose exact raw matrix, axes and training settings you have independently matched. The workflow hash uses selected source and argument values; it is not an input-file checksum.\nExample: Enable only with the verified matching checkpoint in the explicit recovery example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force-use-checkpoint"
          }
        },
        {
          "id": "expected",
          "label": "Prior estimate of the number of cells",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--expected-cells"
          },
          "doc": "Purpose: Set the expected-cell prior and recalculate associated droplet-count priors.\nValue: A positive integer number of cells, approximately the number expected in the loaded sample.\nIf omitted: Estimate the prior from the rank-ordered raw counts.\nConditions: When total droplets are also supplied, their count must be greater than this estimate. The estimate is distinct from the final number of called cells.\nExample: 20 for the supplied small synthetic example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--expected-cells"
          }
        },
        {
          "id": "droplets",
          "label": "Number of droplets evaluated for cell probability",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--total-droplets-included"
          },
          "doc": "Purpose: Choose how many high-count droplets are candidates for cell calling, retaining further empty droplets for training.\nValue: An integer rank on the barcode count curve.\nIf omitted: Infer the cutoff from the raw dataset and priors.\nConditions: Include the plateau of empty droplets and keep the count within the available barcodes. If --expected-cells is supplied, the total must exceed it. Read the chosen counts in the run log.\nExample: 80 for the example with 120 input barcodes and 20 expected cells.",
          "taffish:cli": {
            "origin": "local",
            "long": "--total-droplets-included"
          }
        },
        {
          "id": "cell_prior",
          "label": "Typical cell UMI prior",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--force-cell-umi-prior"
          },
          "doc": "Purpose: Replace the inferred typical cell count prior with a supplied value.\nValue: A count of UMIs per cell, expressed as a number.\nIf omitted: Use the prior computed from the barcode count distribution.\nConditions: Use the same raw-count units as the input. Inspect the logged priors and compare with cell and empty regions of the barcode-rank plot.\nExample: 1300.0 UMIs per cell for the synthetic matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force-cell-umi-prior"
          }
        },
        {
          "id": "empty_prior",
          "label": "Typical empty-droplet UMI prior",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--force-empty-umi-prior"
          },
          "doc": "Purpose: Replace the inferred empty-droplet prior and recalculate its upper count limit.\nValue: A count of UMIs per empty droplet.\nIf omitted: Use the automatically inferred empty count prior.\nConditions: The implementation uses this value together with the typical cell count. Check the resulting separation against the rank curve.\nExample: 70.0 UMIs per empty droplet in the synthetic matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force-empty-umi-prior"
          }
        },
        {
          "id": "model",
          "label": "Background model",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "naive",
                "simple",
                "ambient",
                "swapping",
                "full"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--model"
          },
          "doc": "Purpose: Choose which sources of background contribute to the modeled counts.\nValue: full combines ambient RNA and barcode swapping; ambient models ambient counts; swapping models barcode swapping. simple omits these components for debugging; naive subtracts an estimated ambient profile.\nIf omitted: Use full.\nConditions: The v0.4.0 parser advertises all five values. The fresh naive and simple paths have runtime defects in this release. See the mode diagnostics before choosing either.\nExample: ambient selects the ambient-only model.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model"
          }
        },
        {
          "id": "epochs",
          "label": "Training epochs",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--epochs"
          },
          "doc": "Purpose: Set the number of training passes used for inference.\nValue: An integer count of epochs; use positive values for a fresh fit.\nIf omitted: Train for 150 epochs.\nConditions: The two-epoch tests validate file handling only. The native convergence indicator requires more than 20 recorded training epochs. Extending the original OneCycle schedule past its configured length is unsupported.\nExample: 2 epochs for a small file and output check.",
          "taffish:cli": {
            "origin": "local",
            "long": "--epochs"
          }
        },
        {
          "id": "low_threshold",
          "label": "Low-count droplet cutoff",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--low-count-threshold"
          },
          "doc": "Purpose: Exclude very low-count barcodes when forming the set of droplets used for inference.\nValue: An integer number of UMIs per droplet.\nIf omitted: Use the floor of 5 UMIs together with the estimated empty-droplet threshold.\nConditions: The effective cutoff can exceed this argument. Check the log line that reports the actual trimming threshold.\nExample: 1 for the synthetic count test.",
          "taffish:cli": {
            "origin": "local",
            "long": "--low-count-threshold"
          }
        },
        {
          "id": "z_dim",
          "label": "Latent expression dimension",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--z-dim"
          },
          "doc": "Purpose: Set the number of latent dimensions for cell expression.\nValue: A positive integer number of latent coordinates.\nIf omitted: Use 64 dimensions.\nConditions: Changes the trained model and checkpoint compatibility. A smaller demonstration model is useful for testing file handling.\nExample: 4 latent dimensions.",
          "taffish:cli": {
            "origin": "local",
            "long": "--z-dim"
          }
        },
        {
          "id": "z_layers",
          "label": "Encoder hidden layer widths",
          "type": [
            "null",
            {
              "type": "array",
              "items": "int"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--z-layers"
          },
          "doc": "Purpose: Set the width of each hidden encoder layer for latent expression.\nValue: One or more positive integers, each as a separate argument.\nIf omitted: Use one layer of width 512.\nConditions: The release sorts widths in descending order before building the encoder and uses the reverse order for the decoder.\nExample: [32, 16] supplies a 32-unit layer and a 16-unit layer.",
          "taffish:cli": {
            "origin": "local",
            "long": "--z-layers"
          }
        },
        {
          "id": "training_fraction",
          "label": "Fraction reserved for training",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--training-fraction"
          },
          "doc": "Purpose: Set the share of data assigned to training, leaving the balance for testing.\nValue: A fraction greater than 0 and at most 1.\nIf omitted: Use 0.9.\nConditions: The output H5 testing-fraction metadata is written from the release constant. To identify the requested value use the recorded command in the stem's .log.\nExample: 0.8 reserves a nominal 80 percent for training.",
          "taffish:cli": {
            "origin": "local",
            "long": "--training-fraction"
          }
        },
        {
          "id": "empty_fraction",
          "label": "Empty-droplet share of each training minibatch",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--empty-drop-training-fraction"
          },
          "doc": "Purpose: Set the fraction of each minibatch sampled from droplets considered empty.\nValue: A fraction strictly greater than 0 and strictly less than 1.\nIf omitted: Draw 0.2 of each training minibatch from the empty-droplet set.\nConditions: This share applies to minibatches. The proportion of cells among analyzed barcodes is a separate output metric.\nExample: 0.25 samples one quarter of each minibatch from the empty set.",
          "taffish:cli": {
            "origin": "local",
            "long": "--empty-drop-training-fraction"
          }
        },
        {
          "id": "ignore_features",
          "label": "Feature indices excluded from inference",
          "type": [
            "null",
            {
              "type": "array",
              "items": "int"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--ignore-features"
          },
          "doc": "Purpose: Leave specified features out of inference and restore their raw counts in called-cell rows of the output.\nValue: One or more zero-based integer indices in the input feature order, supplied as separate arguments.\nIf omitted: Do not explicitly blacklist feature indices.\nConditions: Verify indices against the original feature axis and retain other measured features for inference. Rows treated as empty can still be zeroed.\nExample: [0, 2] leaves the first and third features out of the fit.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-features"
          }
        },
        {
          "id": "fpr",
          "label": "Target false-positive rate or rates",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--fpr",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Set the tolerated removal of true signal counts when the estimator uses FPR targets, and name separate output sets when multiple values are given.\nValue: One or more separate CLI words. Decimal rates are in [0,1); 0 is accepted. The parser also accepts the literal cohort, whose behavior depends on the estimator.\nIf omitted: Use a single target of 0.01.\nConditions: A target is not the observed fraction of counts removed. With map and no posterior regularization, separate numeric FPRs produced identical count matrices in the fixed CPU test. See the cohort limitation in the analysis entry.\nExample: [\"0.01\", \"0.05\"] writes two FPR-specific result sets.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fpr"
          }
        },
        {
          "id": "exclude_types",
          "label": "Feature categories excluded from inference",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--exclude-feature-types",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Exclude features matching selected feature-type labels from inference and restore their counts in cell rows.\nValue: One or more exact native feature-type strings, each a single argument; a label can contain spaces.\nIf omitted: Analyze the feature types present, subject to other feature filters.\nConditions: Match the input feature metadata. The parser warns for unknown labels and for excluding Gene Expression. Remaining features must support estimation.\nExample: [\"Antibody Capture\"] supplies one intact feature-type label.",
          "taffish:cli": {
            "origin": "local",
            "long": "--exclude-feature-types"
          }
        },
        {
          "id": "ambient_threshold",
          "label": "Minimum projected ambient counts per feature",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--projected-ambient-count-threshold"
          },
          "doc": "Purpose: Skip features expected to contribute too few ambient counts across all cells.\nValue: A number of projected counts summed across cells for each feature.\nIf omitted: Use a threshold of 0.1 projected counts.\nConditions: Zero includes features with a count in any empty droplet. Features removed from the fit are restored in called cells; inspect the input feature list if other exclusions also apply.\nExample: 0.0 retains features with evidence in empty droplets.",
          "taffish:cli": {
            "origin": "local",
            "long": "--projected-ambient-count-threshold"
          }
        },
        {
          "id": "learning_rate",
          "label": "Training learning rate",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--learning-rate"
          },
          "doc": "Purpose: Set the lower rate of the default OneCycle schedule or the rate of the constant-rate optimizer.\nValue: A positive number strictly below 0.1.\nIf omitted: Use 0.0001.\nConditions: The OneCycle upper rate is ten times the lower rate. Check the training trajectory before changing the setting on a real matrix.\nExample: 0.0002 sets the lower rate to two times ten to the minus four.",
          "taffish:cli": {
            "origin": "local",
            "long": "--learning-rate"
          }
        },
        {
          "id": "checkpoint_mins",
          "label": "Minutes between periodic checkpoints",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--checkpoint-mins"
          },
          "doc": "Purpose: Set how often the training loop considers writing an intermediate recovery point.\nValue: A positive number of minutes.\nIf omitted: Use 7 minutes.\nConditions: A short run can skip periodic saves and still write its final checkpoint. The CLI warns for intervals greater than 15 minutes.\nExample: 2.5 minutes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--checkpoint-mins"
          }
        },
        {
          "id": "final_elbo",
          "label": "Allowed final ELBO deterioration",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--final-elbo-fail-fraction"
          },
          "doc": "Purpose: Trigger training failure when the final held-out ELBO deteriorates too far relative to the initial improvement.\nValue: A positive fractional threshold on the change from the best held-out ELBO.\nIf omitted: Skip this final-ELBO failure test.\nConditions: The loop checks the shortfall relative to the best improvement; at termination it can also reject a final test loss at least this fraction above the best. A retry uses the configured attempt limit.\nExample: 0.2 allows a final deterioration fraction up to 0.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--final-elbo-fail-fraction"
          }
        },
        {
          "id": "epoch_elbo",
          "label": "Allowed deterioration at a test epoch",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--epoch-elbo-fail-fraction"
          },
          "doc": "Purpose: Trigger training failure on a large decline from the preceding held-out evaluation.\nValue: A positive fractional threshold, evaluated when suitable test history exists.\nIf omitted: Skip this epoch-level failure test.\nConditions: After more than two test ELBOs, the numerator is the positive decline from the previous test and the denominator is the absolute difference between the previous and first test ELBO. A short fit may have too few observations.\nExample: 0.3 as the allowed epoch-level fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--epoch-elbo-fail-fraction"
          }
        },
        {
          "id": "tries",
          "label": "Training attempt limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--num-training-tries"
          },
          "doc": "Purpose: Set how many training attempts the ELBO retry logic may use.\nValue: A positive integer number of attempts.\nIf omitted: Use 1 attempt under the configured checks.\nConditions: After exhausting these attempts the implementation can run once without ELBO restrictions and then exit 1 even if files were created. Inspect the final log and trajectory.\nExample: 2 attempts with an ELBO deterioration threshold.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-training-tries"
          }
        },
        {
          "id": "retry_mult",
          "label": "Learning-rate multiplier on retry",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--learning-rate-retry-mult"
          },
          "doc": "Purpose: Scale the learning rate before retrying after a training failure.\nValue: A numeric factor applied to the rate from the failed attempt.\nIf omitted: Multiply the rate by 0.2 on a retry.\nConditions: Takes effect on the retry branch; a successful first run never applies this factor.\nExample: 0.5 halves the rate at the next retry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--learning-rate-retry-mult"
          }
        },
        {
          "id": "posterior_batch",
          "label": "Droplets per posterior computation batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--posterior-batch-size"
          },
          "doc": "Purpose: Trade memory use for the number of batches while evaluating posterior count probabilities.\nValue: A positive integer batch size.\nIf omitted: Use 128.\nConditions: This controls the posterior step. Reducing it can help when this step exhausts memory.\nExample: 32 droplets per posterior batch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--posterior-batch-size"
          }
        },
        {
          "id": "regularization",
          "label": "Posterior regularization method",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "PRq",
                "PRmu",
                "PRmu_gene"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--posterior-regularization"
          },
          "doc": "Purpose: Adjust the fitted posterior before estimating denoised counts.\nValue: PRq shifts expected noise using a mean-plus-scaled-standard-deviation target; PRmu targets mean removal overall; PRmu_gene applies the target per feature.\nIf omitted: Leave the posterior unregularized.\nConditions: PRq requires --alpha. This tagged path requests a CUDA device internally; the CPU and GPU evidence for these modes is stated in the entry.\nExample: PRq with alpha 0.2 on an appropriately provisioned host.",
          "taffish:cli": {
            "origin": "local",
            "long": "--posterior-regularization"
          }
        },
        {
          "id": "alpha",
          "label": "PRq posterior adjustment",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--alpha"
          },
          "doc": "Purpose: Set the multiplier of the posterior noise standard deviation used to calculate PRq targets.\nValue: A numeric multiplier for PRq.\nIf omitted: There is no default alpha. Selecting PRq without it fails validation.\nConditions: It affects the PRq method. Other regularizers use different targets.\nExample: 0.2 in the PRq example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--alpha"
          }
        },
        {
          "id": "q",
          "label": "CDF count estimator quantile",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--q"
          },
          "doc": "Purpose: Choose the cumulative noise-probability threshold used to estimate counts with cdf.\nValue: A number from 0 through 1 inclusive.\nIf omitted: There is no default q. Selecting the cdf estimator without it fails validation.\nConditions: Provide --estimator cdf to apply this quantile. Range checks run whenever --q is supplied.\nExample: 0.5 chooses the median threshold.",
          "taffish:cli": {
            "origin": "local",
            "long": "--q"
          }
        },
        {
          "id": "estimator",
          "label": "Denoised count estimator",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "map",
                "mean",
                "cdf",
                "sample",
                "mckp"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--estimator"
          },
          "doc": "Purpose: Choose how posterior noise counts are converted into denoised counts.\nValue: map uses the most probable count; mean uses a posterior mean; cdf takes the specified quantile; sample draws from the posterior; mckp allocates noise counts against per-feature targets.\nIf omitted: Use mckp.\nConditions: cdf requires --q. The --estimator-multiple-cpu switch concerns mckp. Equal inputs and a changed target FPR can produce identical matrices under map.\nExample: map chooses the posterior mode.",
          "taffish:cli": {
            "origin": "local",
            "long": "--estimator"
          }
        },
        {
          "id": "multicpu",
          "label": "Parallelize the MCKP estimator",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--estimator-multiple-cpu"
          },
          "doc": "Purpose: Allow multiprocessing during MCKP noise-count estimation.\nValue: A switch without a value.\nIf omitted: Use the ordinary estimator execution path.\nConditions: This affects mckp. Other estimators do not gain parallelism from this switch; training thread limits are configured separately.\nExample: Enable with --estimator mckp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--estimator-multiple-cpu"
          }
        },
        {
          "id": "constant_rate",
          "label": "Use a constant-rate optimizer",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--constant-learning-rate"
          },
          "doc": "Purpose: Use ClippedAdam at a constant rate in place of the scheduled optimizer.\nValue: A switch without a value.\nIf omitted: Use the OneCycle learning-rate schedule.\nConditions: Keeping this setting from the first run allows epochs to vary without entering the workflow hash. To extend a run, start with a compatible writable checkpoint.\nExample: Enable when preparing a fit that may be extended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--constant-learning-rate"
          }
        },
        {
          "id": "cpu_threads",
          "label": "CPU threads for PyTorch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--cpu-threads"
          },
          "doc": "Purpose: Limit PyTorch CPU threads during inference.\nValue: An integer of at least 1.\nIf omitted: Use the detected number of logical cores when running on CPU.\nConditions: Applied on the CPU path. The separate MCKP multiprocessing switch controls estimator workers.\nExample: 1 for an isolated small test.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu-threads"
          }
        },
        {
          "id": "debug",
          "label": "Write detailed diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--debug"
          },
          "doc": "Purpose: Enable debug messages in the console diagnostics and the run's named log.\nValue: A switch without a value.\nIf omitted: Log at the ordinary information level.\nConditions: Each new invocation opens its stem's .log for writing. Give retries distinct output stems to retain earlier logs.\nExample: Enable to inspect prior selection and checkpoint behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "truth",
          "label": "Known simulated truth for a report",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 39,
            "prefix": "--truth",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the simulation's known ground-truth H5 to the developer report path.\nValue: One readable matching CellBender simulation truth H5 file.\nIf omitted: Generate the report without supplied ground truth.\nConditions: Use only for an artificial dataset with the required truth structure and matching axes. A normal raw or filtered H5 has a different role. This input does not replace the raw matrix.\nExample: simulated_truth.h5 from the same count simulation.",
          "taffish:cli": {
            "origin": "local",
            "long": "--truth"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The help query prints the native option table. Optional validation warnings can appear here. Open the named count matrices for results.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "label": "Count matrices and companion outputs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Collect matching outputs in the working directory and one subdirectory. Match their stems and FPR suffixes to the result descriptions.",
          "outputBinding": {
            "glob": [
              "*.h5",
              "*/*.h5",
              "*.csv",
              "*/*.csv",
              "*.pdf",
              "*/*.pdf",
              "*.html",
              "*/*.html",
              "*.log",
              "*/*.log",
              "*.tar.gz",
              "*/*.tar.gz"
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
          "doc": "The help query prints the native option table. Optional validation warnings can appear here. Open the named count matrices for results."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Training progress, input and checkpoint messages, and runtime errors are written to the runner log. Read the named .log for the command and inferred priors."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Static output globs collect matching files at the job root and one subdirectory. Deeper outputs, externally named checkpoints and native diagnostics may require separate retention. A compatible cached posterior can leave no new stem_posterior.h5."
        ],
        "basis": "All 37 parser actions, counting help once. --input has file and directory representations; --checkpoint has writable-path and existing-file representations. Each pair emits the same native option."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Remove ambient and barcode-swapping background from an unfiltered droplet count matrix."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Seven input families and the release option table were checked in the CPU image."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Dual-FPR CPU output, original counts, checkpoints and the training-fraction metadata were checked on synthetic data."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The same raw values gave different total_raw_counts when loaded from a Cell Ranger v3 MTX directory, a CSR NPZ and a CSC NPZ. Each comparison used the fixed CPU image."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/cwl-formats-02/npz-csc/observed-counts.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Without the row and column companions a staged NPZ failed to load and named col_index.npy in the diagnostic."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/cwl-formats-02/npz-missing-companions/stderr"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The CPU MCKP run produced the full and filtered matrices with a numeric target."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp/observed.json"
        },
        {
          "kind": "execution",
          "result": "fail",
          "date": "2026-11-25",
          "scope": [
            "MCKP with the literal cohort failed while computing its numeric target."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
        },
        {
          "kind": "execution",
          "result": "fail",
          "date": "2026-11-25",
          "scope": [
            "Fresh simple failed while accessing the empty-droplet threshold."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/simple/stderr"
        },
        {
          "kind": "execution",
          "result": "fail",
          "date": "2026-11-25",
          "scope": [
            "Fresh naive failed when posterior computation looked for a checkpoint."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/naive/stderr"
        },
        {
          "kind": "execution",
          "result": "fail",
          "date": "2026-11-25",
          "scope": [
            "PRq with alpha reached a CUDA-only path on the ARM64 CPU build."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/prq-cpu/stderr"
        },
        {
          "kind": "execution",
          "result": "fail",
          "date": "2026-11-25",
          "scope": [
            "PRmu reached a CUDA-only path on the ARM64 CPU build."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/prmu-cpu/stderr"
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
            "key": "data",
            "label": "Raw input and destination",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "input_file"
              },
              {
                "input": "input_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "truth"
              }
            ]
          },
          {
            "key": "priors",
            "label": "Droplets, model and count priors",
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "expected"
              },
              {
                "input": "droplets"
              },
              {
                "input": "cell_prior"
              },
              {
                "input": "empty_prior"
              },
              {
                "input": "low_threshold"
              }
            ]
          },
          {
            "key": "features",
            "label": "Feature selection",
            "inputs": [
              {
                "input": "ignore_features"
              },
              {
                "input": "exclude_types"
              },
              {
                "input": "ambient_threshold"
              }
            ]
          },
          {
            "key": "training",
            "label": "Training and compute",
            "inputs": [
              {
                "input": "epochs"
              },
              {
                "input": "z_dim"
              },
              {
                "input": "z_layers"
              },
              {
                "input": "training_fraction"
              },
              {
                "input": "empty_fraction"
              },
              {
                "input": "learning_rate"
              },
              {
                "input": "constant_rate"
              },
              {
                "input": "cpu_threads"
              },
              {
                "input": "cuda"
              },
              {
                "input": "debug"
              }
            ]
          },
          {
            "key": "recovery",
            "label": "Checkpoints and training retries",
            "inputs": [
              {
                "input": "checkpoint_path"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "force_checkpoint"
              },
              {
                "input": "checkpoint_mins"
              },
              {
                "input": "final_elbo"
              },
              {
                "input": "epoch_elbo"
              },
              {
                "input": "tries"
              },
              {
                "input": "retry_mult"
              }
            ]
          },
          {
            "key": "estimation",
            "label": "Posterior and denoised count estimates",
            "inputs": [
              {
                "input": "fpr"
              },
              {
                "input": "posterior_batch"
              },
              {
                "input": "regularization"
              },
              {
                "input": "alpha"
              },
              {
                "input": "q"
              },
              {
                "input": "estimator"
              },
              {
                "input": "multicpu"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "raw-input",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "input_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "input_dir"
                  }
                }
              ]
            },
            "doc": "Supply a raw count file or the complete raw MTX directory for analysis.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ],
            "when": {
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
            }
          },
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "output"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "output"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Supply the native output filename for analysis.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ],
            "when": {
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
            }
          },
          {
            "key": "expected-range",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "expected"
              },
              "value": 0
            },
            "doc": "A positive integer number of cells, approximately the number expected in the loaded sample.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "expected"
                  }
                }
              ]
            }
          },
          {
            "key": "cpu_threads-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "cpu_threads"
              },
              "value": 1
            },
            "doc": "An integer of at least 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "cpu_threads"
                  }
                }
              ]
            }
          },
          {
            "key": "tries-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "tries"
              },
              "value": 1
            },
            "doc": "A positive integer number of attempts.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "tries"
                  }
                }
              ]
            }
          },
          {
            "key": "checkpoint_mins-range",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "checkpoint_mins"
              },
              "value": 0
            },
            "doc": "A positive number of minutes.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "checkpoint_mins"
                  }
                }
              ]
            }
          },
          {
            "key": "final_elbo-range",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "final_elbo"
              },
              "value": 0
            },
            "doc": "A positive fractional threshold on the change from the best held-out ELBO.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "final_elbo"
                  }
                }
              ]
            }
          },
          {
            "key": "epoch_elbo-range",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "epoch_elbo"
              },
              "value": 0
            },
            "doc": "A positive fractional threshold, evaluated when suitable test history exists.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "epoch_elbo"
                  }
                }
              ]
            }
          },
          {
            "key": "training_fraction-lower",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "training_fraction"
              },
              "value": 0
            },
            "doc": "A fraction greater than 0 and at most 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "training_fraction"
                  }
                }
              ]
            }
          },
          {
            "key": "training_fraction-upper",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "training_fraction"
              },
              "value": 1
            },
            "doc": "A fraction greater than 0 and at most 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "training_fraction"
                  }
                }
              ]
            }
          },
          {
            "key": "empty_fraction-lower",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "empty_fraction"
              },
              "value": 0
            },
            "doc": "A fraction strictly greater than 0 and strictly less than 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "empty_fraction"
                  }
                }
              ]
            }
          },
          {
            "key": "empty_fraction-upper",
            "severity": "error",
            "assert": {
              "op": "lt",
              "ref": {
                "input": "empty_fraction"
              },
              "value": 1
            },
            "doc": "A fraction strictly greater than 0 and strictly less than 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "empty_fraction"
                  }
                }
              ]
            }
          },
          {
            "key": "learning_rate-lower",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "learning_rate"
              },
              "value": 0
            },
            "doc": "A positive number strictly below 0.1.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "learning_rate"
                  }
                }
              ]
            }
          },
          {
            "key": "learning_rate-upper",
            "severity": "error",
            "assert": {
              "op": "lt",
              "ref": {
                "input": "learning_rate"
              },
              "value": 0.1
            },
            "doc": "A positive number strictly below 0.1.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "learning_rate"
                  }
                }
              ]
            }
          },
          {
            "key": "q-lower",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "q"
              },
              "value": 0
            },
            "doc": "A number from 0 through 1 inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "q"
                  }
                }
              ]
            }
          },
          {
            "key": "q-upper",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "q"
              },
              "value": 1
            },
            "doc": "A number from 0 through 1 inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "q"
                  }
                }
              ]
            }
          },
          {
            "key": "z_layers-words",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "z_layers"
              },
              "min": 1
            },
            "doc": "When supplying this native list provide at least one item.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "z_layers"
                  }
                }
              ]
            }
          },
          {
            "key": "fpr-words",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "fpr"
              },
              "min": 1
            },
            "doc": "When supplying this native list provide at least one item.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "fpr"
                  }
                }
              ]
            }
          },
          {
            "key": "ignore_features-words",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "ignore_features"
              },
              "min": 1
            },
            "doc": "When supplying this native list provide at least one item.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "ignore_features"
                  }
                }
              ]
            }
          },
          {
            "key": "exclude_types-words",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "exclude_types"
              },
              "min": 1
            },
            "doc": "When supplying this native list provide at least one item.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "defined",
                  "ref": {
                    "input": "exclude_types"
                  }
                }
              ]
            }
          },
          {
            "key": "cdf-needs-q",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "q"
              }
            },
            "doc": "CDF estimation requires its CDF threshold.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "eq",
                  "ref": {
                    "input": "estimator"
                  },
                  "value": "cdf"
                }
              ]
            }
          },
          {
            "key": "prq-needs-alpha",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "alpha"
              }
            },
            "doc": "PRq requires the alpha multiplier.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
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
                  "op": "eq",
                  "ref": {
                    "input": "regularization"
                  },
                  "value": "PRq"
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Inspect analysis options",
            "doc": "Show the release-specific flags, model choices and input requirements on stdout. No matrix is needed.",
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
                "doc": "Show the release-specific flags, model choices and input requirements on stdout. No matrix is needed.",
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
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "file",
            "label": "Clean a raw Cell Ranger H5 on CPU",
            "doc": "Select the unfiltered H5 and a new output name. The native default estimates the priors and uses the full model with MCKP. Use the full H5, the called-cell H5 and the run log.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "expected"
              },
              {
                "input": "droplets"
              },
              {
                "input": "epochs"
              },
              {
                "input": "z_dim"
              },
              {
                "input": "z_layers"
              },
              {
                "input": "posterior_batch"
              },
              {
                "input": "cpu_threads"
              },
              {
                "input": "low_threshold"
              },
              {
                "input": "estimator"
              },
              {
                "input": "cell_prior"
              },
              {
                "input": "empty_prior"
              },
              {
                "input": "ignore_features"
              },
              {
                "input": "exclude_types"
              },
              {
                "input": "ambient_threshold"
              },
              {
                "input": "training_fraction"
              },
              {
                "input": "empty_fraction"
              },
              {
                "input": "learning_rate"
              },
              {
                "input": "final_elbo"
              },
              {
                "input": "epoch_elbo"
              },
              {
                "input": "tries"
              },
              {
                "input": "retry_mult"
              },
              {
                "input": "debug"
              },
              {
                "input": "checkpoint_path"
              },
              {
                "input": "checkpoint_mins"
              },
              {
                "input": "constant_rate"
              },
              {
                "input": "q"
              },
              {
                "input": "multicpu"
              },
              {
                "input": "model"
              },
              {
                "input": "help"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "input_dir"
              },
              {
                "input": "cuda"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the unfiltered H5 and a new output name. The native default estimates the priors and uses the full model with MCKP. Use the full H5, the called-cell H5 and the run log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  }
                ]
              },
              {
                "key": "small",
                "doc": "A small artificial input with 120 droplets can use a two-epoch fit to exercise file creation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  },
                  {
                    "ref": {
                      "input": "expected"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "droplets"
                    },
                    "value": 80
                  },
                  {
                    "ref": {
                      "input": "epochs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "z_dim"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "z_layers"
                    },
                    "value": [
                      16
                    ]
                  },
                  {
                    "ref": {
                      "input": "posterior_batch"
                    },
                    "value": 32
                  },
                  {
                    "ref": {
                      "input": "cpu_threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "low_threshold"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "estimator"
                    },
                    "value": "map"
                  }
                ]
              },
              {
                "key": "priors",
                "doc": "Override the two UMI priors after inspecting the synthetic rank curve.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  },
                  {
                    "ref": {
                      "input": "cell_prior"
                    },
                    "value": 1300.0
                  },
                  {
                    "ref": {
                      "input": "empty_prior"
                    },
                    "value": 70.0
                  },
                  {
                    "ref": {
                      "input": "expected"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "droplets"
                    },
                    "value": 80
                  }
                ]
              },
              {
                "key": "features",
                "doc": "Keep selected original features out of inference and retain their raw counts in called-cell rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  },
                  {
                    "ref": {
                      "input": "ignore_features"
                    },
                    "value": [
                      0,
                      2
                    ]
                  },
                  {
                    "ref": {
                      "input": "exclude_types"
                    },
                    "value": [
                      "Antibody Capture"
                    ]
                  },
                  {
                    "ref": {
                      "input": "ambient_threshold"
                    },
                    "value": 0.0
                  }
                ]
              },
              {
                "key": "fit",
                "doc": "Use distinct training and empty-droplet minibatch fractions and a two-layer encoder.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  },
                  {
                    "ref": {
                      "input": "training_fraction"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "empty_fraction"
                    },
                    "value": 0.25
                  },
                  {
                    "ref": {
                      "input": "z_layers"
                    },
                    "value": [
                      32,
                      16
                    ]
                  },
                  {
                    "ref": {
                      "input": "learning_rate"
                    },
                    "value": 0.0002
                  }
                ]
              },
              {
                "key": "retry",
                "doc": "Select ELBO tests, the attempt limit and the factor applied upon retry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  },
                  {
                    "ref": {
                      "input": "final_elbo"
                    },
                    "value": 0.2
                  },
                  {
                    "ref": {
                      "input": "epoch_elbo"
                    },
                    "value": 0.3
                  },
                  {
                    "ref": {
                      "input": "tries"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "retry_mult"
                    },
                    "value": 0.5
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
                "key": "regular-checkpoint",
                "doc": "Save progress during an extendible constant-rate fit to a new archive in this working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  },
                  {
                    "ref": {
                      "input": "checkpoint_path"
                    },
                    "value": "trial.tar.gz"
                  },
                  {
                    "ref": {
                      "input": "checkpoint_mins"
                    },
                    "value": 2.5
                  },
                  {
                    "ref": {
                      "input": "constant_rate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "epochs"
                    },
                    "value": 20
                  }
                ]
              },
              {
                "key": "cdf",
                "doc": "Use the CDF estimator and its quantile.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  },
                  {
                    "ref": {
                      "input": "estimator"
                    },
                    "value": "cdf"
                  },
                  {
                    "ref": {
                      "input": "q"
                    },
                    "value": 0.5
                  }
                ]
              },
              {
                "key": "parallel-estimate",
                "doc": "Permit MCKP multiprocessing on a suitable CPU host.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  },
                  {
                    "ref": {
                      "input": "estimator"
                    },
                    "value": "mckp"
                  },
                  {
                    "ref": {
                      "input": "multicpu"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cpu_threads"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "ambient-only",
                "doc": "Use ambient RNA as the modeled source of removable background.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "ambient"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "output"
                              },
                              "value": ""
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
                                  "input": "checkpoint_file"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "checkpoint_path"
                                }
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_dir"
                        }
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
                              "input": "cuda"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cuda"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matrices",
              "metrics",
              "figures",
              "barcodes",
              "run-log",
              "posterior",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "directory",
            "label": "Clean a raw Cell Ranger MTX directory",
            "doc": "Select the whole v2 or v3 raw matrix directory. For v3, keep matrix.mtx.gz, features.tsv.gz and barcodes.tsv.gz together. Inspect the generated H5 and gene/barcode axes.",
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
                "input": "output"
              },
              {
                "input": "help"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "checkpoint_path"
              },
              {
                "input": "input_file"
              },
              {
                "input": "cuda"
              }
            ],
            "common": [
              {
                "input": "input_dir"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the whole v2 or v3 raw matrix directory. For v3, keep matrix.mtx.gz, features.tsv.gz and barcodes.tsv.gz together. Inspect the generated H5 and gene/barcode axes.",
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
                      "location": "raw_mtx_v3"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "from_mtx.h5"
                  }
                ]
              },
              {
                "key": "v2",
                "doc": "Stage the three uncompressed v2 files as one directory.",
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
                      "location": "raw_mtx_v2"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "from_v2.h5"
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "output"
                              },
                              "value": ""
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
                                  "input": "checkpoint_file"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "checkpoint_path"
                                }
                              }
                            }
                          ]
                        }
                      ]
                    },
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
                          "input": "input_file"
                        }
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
                              "input": "cuda"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cuda"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matrices",
              "metrics",
              "figures",
              "barcodes",
              "run-log",
              "posterior",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "dropseq",
            "label": "Clean a Drop-seq digital-expression table",
            "doc": "Rows are features and the first row supplies the barcode columns. Both .txt and .txt.gz are read. Set a distinct H5 output name and inspect its barcode and feature axes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "help"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "checkpoint_path"
              },
              {
                "input": "input_dir"
              },
              {
                "input": "cuda"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Rows are features and the first row supplies the barcode columns. Both .txt and .txt.gz are read. Set a distinct H5 output name and inspect its barcode and feature axes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_dge.txt.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "dropseq_clean.h5"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dropseq",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "output"
                              },
                              "value": ""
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
                                  "input": "checkpoint_file"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "checkpoint_path"
                                }
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_dir"
                        }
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
                              "input": "cuda"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cuda"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matrices",
              "metrics",
              "figures",
              "barcodes",
              "run-log",
              "posterior",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "rhapsody",
            "label": "Clean a BD Rhapsody count table",
            "doc": "Select the unfiltered MolsPerCell table, with barcode rows and feature columns; .csv and .csv.gz are read. Set a distinct H5 output name and inspect its barcode and feature axes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "help"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "checkpoint_path"
              },
              {
                "input": "input_dir"
              },
              {
                "input": "cuda"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the unfiltered MolsPerCell table, with barcode rows and feature columns; .csv and .csv.gz are read. Set a distinct H5 output name and inspect its barcode and feature axes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "MolsPerCell_Unfiltered.csv.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "rhapsody_clean.h5"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rhapsody",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "output"
                              },
                              "value": ""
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
                                  "input": "checkpoint_file"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "checkpoint_path"
                                }
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_dir"
                        }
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
                              "input": "cuda"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cuda"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matrices",
              "metrics",
              "figures",
              "barcodes",
              "run-log",
              "posterior",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "anndata",
            "label": "Clean an unfiltered AnnData matrix",
            "doc": "Use raw integer counts. CellBender prefers layers['counts'], then X. When X is absent it can use layers['spliced']. Set a distinct H5 output name and inspect its barcode and feature axes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "help"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "checkpoint_path"
              },
              {
                "input": "input_dir"
              },
              {
                "input": "cuda"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use raw integer counts. CellBender prefers layers['counts'], then X. When X is absent it can use layers['spliced']. Set a distinct H5 output name and inspect its barcode and feature axes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "anndata_clean.h5"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-anndata",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "output"
                              },
                              "value": ""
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
                                  "input": "checkpoint_file"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "checkpoint_path"
                                }
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_dir"
                        }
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
                              "input": "cuda"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cuda"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matrices",
              "metrics",
              "figures",
              "barcodes",
              "run-log",
              "posterior",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "loom",
            "label": "Clean an unfiltered Loom matrix",
            "doc": "Use a Loom count matrix covering all measured barcodes, including empty droplets, with the Gene and CellID axes. Set a distinct H5 output name and inspect its barcode and feature axes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "help"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "checkpoint_path"
              },
              {
                "input": "input_dir"
              },
              {
                "input": "cuda"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a Loom count matrix covering all measured barcodes, including empty droplets, with the Gene and CellID axes. Set a distinct H5 output name and inspect its barcode and feature axes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw.loom"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "loom_clean.h5"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-loom",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "output"
                              },
                              "value": ""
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
                                  "input": "checkpoint_file"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "checkpoint_path"
                                }
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_dir"
                        }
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
                              "input": "cuda"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cuda"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matrices",
              "metrics",
              "figures",
              "barcodes",
              "run-log",
              "posterior",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "npz",
            "label": "Clean a sparse NPZ with both axis files",
            "doc": "Stage the barcode-by-feature SciPy sparse NPZ with row_index.npy and col_index.npy beside it, using explicit File.secondaryFiles as in the example. A bare NPZ lacks the axes. Set a distinct H5 output name and inspect its barcode and feature axes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "help"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "checkpoint_path"
              },
              {
                "input": "input_dir"
              },
              {
                "input": "cuda"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stage the barcode-by-feature SciPy sparse NPZ with row_index.npy and col_index.npy beside it, using explicit File.secondaryFiles as in the example. A bare NPZ lacks the axes. Set a distinct H5 output name and inspect its barcode and feature axes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "sparse/raw.npz",
                      "secondaryFiles": [
                        {
                          "class": "File",
                          "location": "sparse/row_index.npy"
                        },
                        {
                          "class": "File",
                          "location": "sparse/col_index.npy"
                        }
                      ]
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "npz_clean.h5"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-npz",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "output"
                              },
                              "value": ""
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
                                  "input": "checkpoint_file"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "checkpoint_path"
                                }
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_dir"
                        }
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
                              "input": "cuda"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cuda"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matrices",
              "metrics",
              "figures",
              "barcodes",
              "run-log",
              "posterior",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "rates",
            "label": "Produce output sets at several target FPRs",
            "doc": "Supply at least two target rates. Read the _FPR_0.01 and _FPR_0.05 H5, metrics and HTML outputs; the shared log, barcode list and PDF keep the multi stem.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "fpr"
              },
              {
                "input": "estimator"
              },
              {
                "input": "help"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "checkpoint_path"
              },
              {
                "input": "input_dir"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "fpr"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply at least two target rates. Read the _FPR_0.01 and _FPR_0.05 H5, metrics and HTML outputs; the shared log, barcode list and PDF keep the multi stem.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "multi.h5"
                  },
                  {
                    "ref": {
                      "input": "fpr"
                    },
                    "value": [
                      "0.01",
                      "0.05"
                    ]
                  }
                ]
              },
              {
                "key": "map-comparison",
                "doc": "MAP without regularization can produce identical matrices at both target labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "multi.h5"
                  },
                  {
                    "ref": {
                      "input": "fpr"
                    },
                    "value": [
                      "0.01",
                      "0.05"
                    ]
                  },
                  {
                    "ref": {
                      "input": "estimator"
                    },
                    "value": "map"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rates",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "output"
                              },
                              "value": ""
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
                                  "input": "checkpoint_file"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "checkpoint_path"
                                }
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_dir"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fpr"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "fpr"
                      },
                      "min": 2
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matrices",
              "metrics",
              "figures",
              "barcodes",
              "run-log",
              "posterior",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "resume",
            "label": "Recompute outputs from a matching checkpoint",
            "doc": "Use the exact original input, workflow and a trusted checkpoint containing the posterior. Stage the input at its original recorded path when exact hash matching is required. Choose a different output stem and verify the load message in its log.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "fpr"
              },
              {
                "input": "force_checkpoint"
              },
              {
                "input": "help"
              },
              {
                "input": "checkpoint_path"
              },
              {
                "input": "input_dir"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "checkpoint_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the exact original input, workflow and a trusted checkpoint containing the posterior. Stage the input at its original recorded path when exact hash matching is required. Choose a different output stem and verify the load message in its log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "reused.h5"
                  },
                  {
                    "ref": {
                      "input": "checkpoint_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ckpt.tar.gz"
                    }
                  }
                ]
              },
              {
                "key": "new-rate",
                "doc": "Use the saved fit at a different target FPR.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "reused.h5"
                  },
                  {
                    "ref": {
                      "input": "checkpoint_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ckpt.tar.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "fpr"
                    },
                    "value": [
                      "0.05"
                    ]
                  }
                ]
              },
              {
                "key": "verified-recovery",
                "doc": "After verifying the original input identity, ordering and training settings independently, use the release's explicit recovery override.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "reused.h5"
                  },
                  {
                    "ref": {
                      "input": "checkpoint_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ckpt.tar.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "force_checkpoint"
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "output"
                              },
                              "value": ""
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
                                  "input": "checkpoint_file"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "checkpoint_path"
                                }
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_dir"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "checkpoint_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matrices",
              "metrics",
              "figures",
              "barcodes",
              "run-log",
              "posterior",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "gpu",
            "label": "Run with an exposed CUDA device",
            "doc": "Set TAFFISH_CELLBENDER_GPU=1 on native Linux x86_64 with an NVIDIA device and compatible backend, then request --cuda. The CPU image rejects --cuda. Only argument transport and the CPU diagnostic were tested here.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "cuda"
              },
              {
                "input": "regularization"
              },
              {
                "input": "alpha"
              },
              {
                "input": "help"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "checkpoint_path"
              },
              {
                "input": "input_dir"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "cuda"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set TAFFISH_CELLBENDER_GPU=1 on native Linux x86_64 with an NVIDIA device and compatible backend, then request --cuda. The CPU image rejects --cuda. Only argument transport and the CPU diagnostic were tested here.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  },
                  {
                    "ref": {
                      "input": "cuda"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "prq",
                "doc": "Use the PRq regularizer and its alpha on compatible GPU hardware; this advanced path was not run on a GPU.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw_feature_bc_matrix.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "clean.h5"
                  },
                  {
                    "ref": {
                      "input": "cuda"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "regularization"
                    },
                    "value": "PRq"
                  },
                  {
                    "ref": {
                      "input": "alpha"
                    },
                    "value": 0.2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gpu",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "output"
                              },
                              "value": ""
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
                                  "input": "checkpoint_file"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "checkpoint_path"
                                }
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_dir"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cuda"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matrices",
              "metrics",
              "figures",
              "barcodes",
              "run-log",
              "posterior",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "truth",
            "label": "Compare a simulated dataset with known truth",
            "doc": "Supply the raw simulated H5 and its matching simulation-truth H5 for the developer report. The native CLI checks readability. Inspect the resulting report and its .log.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "truth"
              },
              {
                "input": "help"
              },
              {
                "input": "checkpoint_file"
              },
              {
                "input": "checkpoint_path"
              },
              {
                "input": "input_dir"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "truth"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the raw simulated H5 and its matching simulation-truth H5 for the developer report. The native CLI checks readability. Inspect the resulting report and its .log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "simulated_raw.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "simulation.h5"
                  },
                  {
                    "ref": {
                      "input": "truth"
                    },
                    "value": {
                      "class": "File",
                      "location": "simulated_truth.h5"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-truth",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "output"
                              },
                              "value": ""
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
                                  "input": "checkpoint_file"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "checkpoint_path"
                                }
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_dir"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "truth"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
                  "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matrices",
              "metrics",
              "figures",
              "barcodes",
              "run-log",
              "posterior",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The help query prints the native option table. Optional validation warnings can appear here. Open the named count matrices for results.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Training progress, input and checkpoint messages, and runtime errors are written to the runner log. Read the named .log for the command and inferred priors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "matrices",
            "label": "Full and filtered count matrices",
            "doc": "Cell Ranger v3 H5: stem.h5 keeps the input barcode axis with denoised counts; stem_filtered.h5 retains droplets with cell probability strictly greater than 0.5. Multiple FPRs produce stem_FPR_<value>.h5 and matching filtered files. Existing files at these names can be overwritten.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "metrics",
            "label": "Run metrics and their denominators",
            "doc": "The headerless stem_metrics.csv gives one key and value per row at each FPR. total_raw_counts sums the current in-memory matrix. In a full-model CPU MAP run with the same 34,394 raw UMIs, Cell Ranger H5 and a row-compressed (CSR) NPZ reported 27,330 after non-cell rows were zeroed in place. A Cell Ranger v3 MTX directory and a column-compressed (CSC) NPZ instead retained the original total. The helper converts a CSC matrix to a CSR copy before zeroing. Each full output contained 27,123 counts; total_counts_removed was therefore 207 or 7,271 depending on the input representation. To recover all input UMIs independently, sum /matrix/data in the original v3 H5, the counts in the original Matrix Market file, or the original SciPy sparse NPZ. For the called-cell subset read total_raw_counts_in_cells and check the barcode indices against the raw matrix. found_cells uses probability >=0.5; the filtered matrix uses >0.5. The denominator of fraction_of_analyzed_droplets_that_are_nonempty is the number of analyzed barcodes. Read the metric beside the full H5, /metadata/barcodes_analyzed_inds, /droplet_latents/cell_probability, and the matching log.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "figures",
            "label": "Static report and summary plots",
            "doc": "The stem.pdf is shared across FPRs. The per-rate stem[_FPR_<value>]_report.html contains diagnostics. Plotting/report warnings can leave files missing after inference. Inspect the report and the run log.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "barcodes",
            "label": "Called barcode list",
            "doc": "stem_cell_barcodes.csv contains the strict >0.5 calls, one barcode per line without a header, shared across rates. Match IDs to the full matrix.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "run-log",
            "label": "Run log and effective settings",
            "doc": "stem.log records the exact request, prior estimates, cutoff, checkpoint decision and training trajectory. Read --training-fraction here: H5 /metadata/fraction_data_used_for_testing is calculated from the release constant 0.9 even when another fraction was supplied.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "posterior",
            "label": "Computed or reused posterior",
            "doc": "A fresh fit writes stem_posterior.h5. When an existing posterior is loaded from the checkpoint the new stem may have no posterior file. A scratch file posterior.h5 can appear in the working directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          },
          {
            "key": "checkpoint",
            "label": "Training recovery archive",
            "doc": "The default ckpt.tar.gz is in the working directory. A different --checkpoint names the read/write archive. It can be rewritten to include the posterior; retain the original input and a copy of the first archive.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/native-01/remove-background-help/stdout",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/cli.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/run.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/source/upstream-02/files/cellbender/remove_background/sparse_utils.py",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/matrices-02/counts/files/observations.json",
              "../../../../../../logs/bio/tools/cellbender/0.4.0-r1/rev-1/modes-01/observations/mckp-cohort/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "All tagged parser options are modeled. Lists are sent as separate words. For nested CWL launches, expose the staging directory and the source of its links inside the package container. Match staged NPZ sidecars explicitly and use a writable copy for checkpoint updates. Compare total droplets against expected cells, individual FPR tokens, layer widths, input bytes and access rights separately; these relationships cannot all be expressed by the local profile."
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
