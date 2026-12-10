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
  "taffish:entryBasis": "The fixed command-mode package owns the host queries, the container dispatcher, Circos, gddiag, list.modules, test.modules and its smoke helper. The bundled Perl interpreter and shell utilities belong to their own projects. Native option spellings and relationships were checked against the exact archive and ARM64 image.",
  "taffish:app": {
    "repository": "https://github.com/taffish/circos",
    "name": "circos",
    "version": "0.69-10-r1",
    "command": "taf-circos"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Circos task",
      "doc": "Read the TAFFISH package help on stdout. Choose the renderer for a circular figure, the GD diagnostic for palette and font tests, or a module query. The host also accepts -h.",
      "baseCommand": [
        "taf-circos",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH package help on stdout. Choose the renderer for a circular figure, the GD diagnostic for palette and font tests, or a module query. The host also accepts -h.",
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
          "doc": "Read the TAFFISH package help on stdout. Choose the renderer for a circular figure, the GD diagnostic for palette and font tests, or a module query. The host also accepts -h."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host diagnostics appear here."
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
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Release-specific native queries, expected diagnostics, or data products as recorded for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#dispatcher",
            "#circos",
            "#gddiag",
            "#list-modules",
            "#test-modules",
            "#smoke"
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
            "label": "Choose a Circos task",
            "doc": "Read the TAFFISH package help on stdout. Choose the renderer for a circular figure, the GD diagnostic for palette and font tests, or a module query. The host also accepts -h.",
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
                "doc": "Read the TAFFISH package help on stdout. Choose the renderer for a circular figure, the GD diagnostic for palette and font tests, or a module query. The host also accepts -h.",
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
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/host-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package help on stdout. Choose the renderer for a circular figure, the GD diagnostic for palette and font tests, or a module query. The host also accepts -h.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/host-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host diagnostics appear here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/host-help/stdout"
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
      "label": "Identify the TAFFISH package",
      "doc": "Read the package, canonical repository and full wrapper version 0.69-10-r1 on stdout. The host also accepts -v. Use the native Circos version query for the engine version.",
      "baseCommand": [
        "taf-circos",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the package, canonical repository and full wrapper version 0.69-10-r1 on stdout. The host also accepts -v. Use the native Circos version query for the engine version.",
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
          "doc": "Read the package, canonical repository and full wrapper version 0.69-10-r1 on stdout. The host also accepts -v. Use the native Circos version query for the engine version."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host diagnostics appear here."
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
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Release-specific native queries, expected diagnostics, or data products as recorded for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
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
            "label": "Identify the TAFFISH package",
            "doc": "Read the package, canonical repository and full wrapper version 0.69-10-r1 on stdout. The host also accepts -v. Use the native Circos version query for the engine version.",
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
                "doc": "Read the package, canonical repository and full wrapper version 0.69-10-r1 on stdout. The host also accepts -v. Use the native Circos version query for the engine version.",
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
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/host-version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the package, canonical repository and full wrapper version 0.69-10-r1 on stdout. The host also accepts -v. Use the native Circos version query for the engine version.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/host-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host diagnostics appear here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/host-version/stdout"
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
      "label": "Preview the packaged launcher",
      "doc": "Print the default runner's shell code on stdout. In a terminal, supply native command words after --compile to inspect a specific invocation before executing it.",
      "baseCommand": [
        "taf-circos",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the default runner's shell code on stdout. In a terminal, supply native command words after --compile to inspect a specific invocation before executing it.",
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
          "doc": "Print the default runner's shell code on stdout. In a terminal, supply native command words after --compile to inspect a specific invocation before executing it."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host diagnostics appear here."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form prints the default preview. Terminal --compile also accepts native arguments."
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
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Release-specific native queries, expected diagnostics, or data products as recorded for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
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
            "label": "Preview the packaged launcher",
            "doc": "Print the default runner's shell code on stdout. In a terminal, supply native command words after --compile to inspect a specific invocation before executing it.",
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
                "doc": "Print the default runner's shell code on stdout. In a terminal, supply native command words after --compile to inspect a specific invocation before executing it.",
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
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/docker-welcome/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the default runner's shell code on stdout. In a terminal, supply native command words after --compile to inspect a specific invocation before executing it.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/docker-welcome/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host diagnostics appear here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/target/taf-circos-v0.69-10-r1",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/docker-welcome/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "The form prints the default preview. Terminal --compile also accepts native arguments."
        }
      }
    },
    {
      "id": "#dispatcher",
      "class": "CommandLineTool",
      "label": "Read the package dispatcher menu and queries",
      "doc": "With no arguments this container helper prints a short menu. It is also what the bare taf-circos launcher runs. The first --version or --modules word selects a native query and the helper ignores later words in those two branches. A leading plotting option otherwise forwards to circos. Use the named renderer to prepare a plotting job.",
      "baseCommand": [
        "taf-circos",
        "taf-circos-entrypoint"
      ],
      "inputs": [
        {
          "id": "version",
          "label": "Ask the dispatcher for native version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--version"
          },
          "doc": "Purpose: Forward to circos -v and print the upstream program version.\nValue: A switch taking no following value.\nIf omitted: With no switches this helper prints its command menu.\nConditions: The outer wrapper's -- --version reaches this same branch.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "modules",
          "label": "Ask the dispatcher to check modules",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--modules"
          },
          "doc": "Purpose: Forward to circos -modules and print the module status table.\nValue: A switch taking no following value.\nIf omitted: With no switches this helper prints its command menu.\nConditions: The outer wrapper's -- --modules also reaches this branch. The dispatcher selects from the first word.\nExample: Enable --modules.",
          "taffish:cli": {
            "origin": "local",
            "long": "--modules"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The menu, native version or module rows appear here.",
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
          "doc": "The menu, native version or module rows appear here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Consult stderr if the helper cannot start the selected command."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The menu and the two first-word queries are bound here. Use the renderer for plotting options and the named Circos helpers for their own commands."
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
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-entrypoint"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Release-specific native queries, expected diagnostics, or data products as recorded for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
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
            "key": "query",
            "label": "Help, version and modules",
            "inputs": [
              {
                "input": "version"
              },
              {
                "input": "modules"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "menu",
            "label": "Read the container menu",
            "doc": "Show the short dispatcher menu and paths bundled in the image.",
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
                "input": "modules"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Show the short dispatcher menu and paths bundled in the image.",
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
                      "op": "not",
                      "arg": {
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
                              "input": "modules"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "modules"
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
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-entrypoint",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/welcome/stdout",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/forward-modules/stdout"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-entrypoint",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/welcome/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/forward-modules/stdout"
            ]
          },
          {
            "key": "version",
            "label": "Read the engine version",
            "doc": "Forward the version request to the native renderer.",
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
                "doc": "Forward the version request to the native renderer.",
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
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-entrypoint",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/welcome/stdout",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/forward-modules/stdout"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-entrypoint",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/welcome/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/forward-modules/stdout"
            ]
          },
          {
            "key": "modules",
            "label": "Check Perl dependencies",
            "doc": "Forward to circos -modules and inspect one status row per checked dependency.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "modules"
              },
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "modules"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Forward to circos -modules and inspect one status row per checked dependency.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "modules"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-modules",
                "severity": "error",
                "assert": {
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
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "modules"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "modules"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-entrypoint",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/welcome/stdout",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/forward-modules/stdout"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-entrypoint",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/welcome/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/forward-modules/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The menu, native version or module rows appear here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-entrypoint",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/welcome/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/forward-modules/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Consult stderr if the helper cannot start the selected command.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-entrypoint",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/welcome/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/forward-modules/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "The menu and the two first-word queries are bound here. Use the renderer for plotting options and the named Circos helpers for their own commands."
        }
      }
    },
    {
      "id": "#circos",
      "class": "CommandLineTool",
      "label": "Render a circular plot or inspect a Circos project",
      "doc": "Run Circos 0.69-10 on a plain-text configuration. Prepare the karyotype and any track, link, font or included configuration files it references. A staged config File with an optional named sidecar and a mounted project path are available. You may also run from a prepared project working directory. Leave stdin unused. Before parsing plot options, this release searches every command-line word for -module without regard to case. A matching plot name, path or setting can print the dependency table and exit successfully without writing a figure.",
      "baseCommand": [
        "taf-circos",
        "circos"
      ],
      "inputs": [
        {
          "id": "config",
          "label": "Plot configuration",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-configfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a Circos text configuration. The conventional -conf abbreviation selects this same option.\nValue: A File declaring the karyotype, ideogram, image, colors and fonts. Configurations may include other files and data tracks.\nIf omitted: Circos searches for circos.conf from its working directory and other search roots.\nConditions: Stage circle.karyotype.txt beside circle.conf for the example. Other projects choose their own filenames and layout. If the sibling is absent, the renderer may find a same-named file elsewhere in its search path. Use -debug_group io to read the resolved path on stdout.\nExample: circle.conf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-configfile"
          },
          "secondaryFiles": [
            {
              "pattern": "^.karyotype.txt",
              "required": false
            }
          ]
        },
        {
          "id": "project_config",
          "label": "Configuration in a mounted project",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-configfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read a configuration at its native path, keeping its includes, karyotype, links and track folders together.\nValue: One container-visible pathname. Relative data names must resolve in the working directory or configured search roots.\nIf omitted: Use the staged configuration if given, otherwise native discovery.\nConditions: Text does not stage files. Mount the project at the indicated location. If both forms are used, this occurrence follows the staged file.\nExample: /data/project/etc/figure.conf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-configfile"
          }
        },
        {
          "id": "param",
          "label": "Override a configuration setting",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-param",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set one parameter at a named path in the merged Circos configuration.\nValue: A single PATH=VALUE assignment. Use slashes between nested block names. yes and no are normalized where applicable.\nIf omitted: Use the configuration's setting.\nConditions: Use a unique block path. Explicitly starred definitions can take precedence during the later configuration merge.\nExample: ideogram/show_label=no.",
          "taffish:cli": {
            "origin": "local",
            "short": "-param"
          }
        },
        {
          "id": "more_params",
          "label": "Additional ordered configuration overrides",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Send further repeatable -param assignments. This form uses the release's single-word --param=PATH=VALUE syntax.\nValue: One complete --param=PATH=VALUE word per list item, in order. Repeat for as many changes as needed.\nIf omitted: No additional override words are sent.\nConditions: Supply the --param= prefix in every item. The fixed encoder quotes items separately. The form cannot validate the contents of arbitrary Circos settings.\nExample: [\"--param=image/radius=100p\", \"--param=show_tick_labels=no\"]."
        },
        {
          "id": "dump",
          "label": "Print the complete configuration",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-cdump"
          },
          "doc": "Purpose: Print the post-merge configuration to stdout and exit before drawing.\nValue: A switch taking no following value.\nIf omitted: Continue to draw the requested figure.\nConditions: The configuration is parsed and validated first. With -silent the successful dump can have empty stdout.\nExample: Enable -cdump.",
          "taffish:cli": {
            "origin": "local",
            "short": "-cdump"
          }
        },
        {
          "id": "dump_key",
          "label": "Inspect one configuration section",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-cdump",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Print a selected configuration subtree or filter its keys and exit before drawing.\nValue: A path using slash or dot. Append a colon and a key pattern to filter a section.\nIf omitted: Use the normal render path, or the complete dump when requested.\nConditions: The example selects radius under image. Avoid -silent when reading the result.\nExample: image:radius.",
          "taffish:cli": {
            "origin": "local",
            "short": "-cdump"
          }
        },
        {
          "id": "outdir",
          "label": "Output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "prefix": "-outputdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the named graphics below this directory. The short spelling -dir is equivalent.\nValue: One writable directory path in the runtime. A relative path is resolved from the working directory.\nIf omitted: Use image.dir from the configuration, ordinarily a dot in the shipped image settings.\nConditions: Create the directory first. The application reports a missing-directory error. Use the runner's working directory to collect outputs.\nExample: ..",
          "taffish:cli": {
            "origin": "local",
            "short": "-outputdir"
          }
        },
        {
          "id": "outname",
          "label": "Output basename or filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "-outputfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the output base. The native alias is -file. Circos derives PNG and SVG names from the base and image settings.\nValue: One name or relative path. Use an extensionless base to follow the format flags alone.\nIf omitted: Use image.file, which is circos.png with the packaged image.generic.conf.\nConditions: Files can be replaced. Avoid -module anywhere in the name, including mixed case. For example, chart-ModulePanel triggers a module report while chart_modulePanel draws the figure. A lowercase .png or .svg in the requested name can enable that writer even if its negative flag is present.\nExample: figure.",
          "taffish:cli": {
            "origin": "local",
            "short": "-outputfile"
          }
        },
        {
          "id": "png",
          "label": "Enable raster output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-png"
          },
          "doc": "Purpose: Request a PNG raster alongside any other enabled format.\nValue: A switch taking no following value.\nIf omitted: The image block and output name determine the raster format.\nConditions: For raster alone use an extensionless name and -nosvg.\nExample: Enable -png.",
          "taffish:cli": {
            "origin": "local",
            "short": "-png"
          }
        },
        {
          "id": "no_png",
          "label": "Turn off the PNG configuration switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-nopng"
          },
          "doc": "Purpose: Disable the image.png switch.\nValue: A switch taking no following value.\nIf omitted: The configuration and name govern PNG.\nConditions: A name containing .png still selects PNG. If both formats would be off the renderer falls back to PNG.\nExample: Enable -nopng.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nopng"
          }
        },
        {
          "id": "svg",
          "label": "Enable vector output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-svg"
          },
          "doc": "Purpose: Request an SVG vector image alongside other enabled formats.\nValue: A switch taking no following value.\nIf omitted: The image block and output name determine the vector format.\nConditions: For SVG alone, use an extensionless name and -nopng.\nExample: Enable -svg.",
          "taffish:cli": {
            "origin": "local",
            "short": "-svg"
          }
        },
        {
          "id": "no_svg",
          "label": "Turn off the SVG configuration switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-nosvg"
          },
          "doc": "Purpose: Disable the image.svg switch.\nValue: A switch taking no following value.\nIf omitted: The image block and output name determine SVG.\nConditions: A name containing .svg can still select SVG. Inspect both the returned image list and the requested name.\nExample: Enable -nosvg.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nosvg"
          }
        },
        {
          "id": "imagemap",
          "label": "Set the legacy imagemap flag",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-imagemap"
          },
          "doc": "Purpose: Set the accepted top-level imagemap option. The default test configuration still produces only graphics with this flag alone.\nValue: A switch taking no following value.\nIf omitted: The shipped housekeeping value for imagemap is no.\nConditions: To create an HTML map, enable image/image_map_use in the configuration or with -param. Include URLs on mapped elements for clickable areas.\nExample: Enable -imagemap.",
          "taffish:cli": {
            "origin": "local",
            "short": "-imagemap"
          }
        },
        {
          "id": "rebuild",
          "label": "Rebuild the palette cache",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-color_cache_rebuild"
          },
          "doc": "Purpose: Force reconstruction of the named-color cache during allocation.\nValue: A switch taking no following value.\nIf omitted: The engine may reuse an existing cache.\nConditions: Cache files are working data. The default location is derived from the temporary directory and the filename includes runtime identity.\nExample: Enable -color_cache_rebuild.",
          "taffish:cli": {
            "origin": "local",
            "short": "-color_cache_rebuild"
          }
        },
        {
          "id": "static_cache",
          "label": "Reuse a static palette cache",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-color_cache_static"
          },
          "doc": "Purpose: Permit reuse without normal freshness comparison when a cache exists.\nValue: A switch taking no following value.\nIf omitted: The packaged housekeeping configuration enables static reuse.\nConditions: Use a writable temporary/cache location. A simultaneous rebuild request forces reconstruction.\nExample: Enable -color_cache_static.",
          "taffish:cli": {
            "origin": "local",
            "short": "-color_cache_static"
          }
        },
        {
          "id": "randomize",
          "label": "Randomize all colors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-randomcolor"
          },
          "doc": "Purpose: Use Circos's random RGB transform when resolving colors.\nValue: A switch taking no following value.\nIf omitted: Use the ordinary palette.\nConditions: Actual colors vary. The implementation also prints transformed values, so stdout can grow.\nExample: Enable -randomcolor.",
          "taffish:cli": {
            "origin": "local",
            "short": "-randomcolor"
          }
        },
        {
          "id": "random_except",
          "label": "Randomize except named colors",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-randomcolor",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Use random colors while preserving specific named colors.\nValue: One comma-separated string of color names.\nIf omitted: Normal color mapping applies unless a transformation is otherwise selected.\nConditions: Names are compared against the resolved color name. Do not infer values from a changed palette.\nExample: white,black.",
          "taffish:cli": {
            "origin": "local",
            "short": "-randomcolor"
          }
        },
        {
          "id": "transform",
          "label": "Apply the WMMN palette transform",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-wmmn"
          },
          "doc": "Purpose: Apply the release's alternate color transform, which treats white specially and remaps the remaining colors.\nValue: A switch taking no following value.\nIf omitted: Use the ordinary palette.\nConditions: Choose one transformation when comparing figures. Compare geometry separately from color.\nExample: Enable -wmmn.",
          "taffish:cli": {
            "origin": "local",
            "short": "-wmmn"
          }
        },
        {
          "id": "transform_except",
          "label": "Transform except named colors",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-wmmn",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Apply the alternate transform while preserving specified color names.\nValue: One comma-separated list of names.\nIf omitted: Use ordinary colors unless a transformation is enabled.\nConditions: The randomcolor branch is checked first in the release. Compare one transform at a time.\nExample: white,black.",
          "taffish:cli": {
            "origin": "local",
            "short": "-wmmn"
          }
        },
        {
          "id": "help",
          "label": "Read the native synopsis",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-help"
          },
          "doc": "Purpose: Print native plotting command usage.\nValue: A switch taking no following value.\nIf omitted: Continue with the chosen task.\nConditions: The packaged command writes usage to stderr and exits 2. Host --help displays separate TAFFISH help on stdout.\nExample: Enable -help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-help"
          }
        },
        {
          "id": "manual",
          "label": "Request the native manual",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-man"
          },
          "doc": "Purpose: Ask Pod::Usage for the full manual.\nValue: A switch taking no following value.\nIf omitted: Proceed with the selected operation.\nConditions: This release image lacks its perl-doc viewer and pager. The request returns exit 1 on stderr. The POD manual is present in the versioned bin/circos source.\nExample: Enable -man.",
          "taffish:cli": {
            "origin": "local",
            "short": "-man"
          }
        },
        {
          "id": "version",
          "label": "Identify native Circos",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-version"
          },
          "doc": "Purpose: Show the upstream version, release date and Perl version on stdout. -v is a working native abbreviation.\nValue: A switch taking no following value.\nIf omitted: Do not request a version report.\nConditions: Use the explicit circos command to distinguish this from the host's version query.\nExample: Enable -version.",
          "taffish:cli": {
            "origin": "local",
            "short": "-version"
          }
        },
        {
          "id": "modules",
          "label": "Check installed Perl modules",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-modules"
          },
          "doc": "Purpose: Load the release's required Perl modules and report their status and versions.\nValue: A switch taking no following value.\nIf omitted: The program still checks dependencies on startup but normally draws the selected figure.\nConditions: No configuration is needed. Inspect the ok or missing rows. This early check also matches the substring -module anywhere in any argument, ignoring case.\nExample: Enable -modules.",
          "taffish:cli": {
            "origin": "local",
            "short": "-modules"
          }
        },
        {
          "id": "silent",
          "label": "Suppress routine reporting",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-silent"
          },
          "doc": "Purpose: Suppress ordinary debug/status output, including text returned by a configuration dump.\nValue: A switch taking no following value.\nIf omitted: Show the native progress groups.\nConditions: Rendering still creates the selected files. Read stderr and the exit status for failures.\nExample: Enable -silent.",
          "taffish:cli": {
            "origin": "local",
            "short": "-silent"
          }
        },
        {
          "id": "paranoid",
          "label": "Enable strict diagnostic handling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-paranoid"
          },
          "doc": "Purpose: Set Circos's configured paranoid mode for rendering.\nValue: A switch taking no following value.\nIf omitted: The packaged housekeeping file sets paranoid to yes.\nConditions: Its effect depends on which diagnostic the plot encounters.\nExample: Enable -paranoid.",
          "taffish:cli": {
            "origin": "local",
            "short": "-paranoid"
          }
        },
        {
          "id": "no_paranoid",
          "label": "Disable paranoid diagnostic handling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-noparanoid"
          },
          "doc": "Purpose: Turn off the configured paranoid setting for this run.\nValue: A switch taking no following value.\nIf omitted: Use the value in the configuration.\nConditions: A valid figure can be identical with either setting. Input and filesystem errors can still fail.\nExample: Enable -noparanoid.",
          "taffish:cli": {
            "origin": "local",
            "short": "-noparanoid"
          }
        },
        {
          "id": "warnings",
          "label": "Display optional warnings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-warnings"
          },
          "doc": "Purpose: Enable the configured Circos warning reports.\nValue: A switch taking no following value.\nIf omitted: The packaged housekeeping value is no.\nConditions: A figure that triggers no warning may produce none.\nExample: Enable -warnings.",
          "taffish:cli": {
            "origin": "local",
            "short": "-warnings"
          }
        },
        {
          "id": "no_warnings",
          "label": "Suppress optional warnings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "-nowarnings"
          },
          "doc": "Purpose: Disable optional warning reports for this run.\nValue: A switch taking no following value.\nIf omitted: Use the configured value.\nConditions: Fatal errors still require checking the exit status.\nExample: Enable -nowarnings.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nowarnings"
          }
        },
        {
          "id": "error_menu",
          "label": "List built-in diagnostic identifiers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "-fakeerror"
          },
          "doc": "Purpose: List the available error categories and identifiers and exit.\nValue: A switch taking no following value.\nIf omitted: Do not request the built-in diagnostic catalog.\nConditions: No data files or plot configuration are needed.\nExample: Enable -fakeerror.",
          "taffish:cli": {
            "origin": "local",
            "short": "-fakeerror"
          }
        },
        {
          "id": "error_key",
          "label": "Look up a built-in diagnostic",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-fakeerror",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: List identifiers for a category, search by identifier, or request the actual demonstration error.\nValue: Use CATEGORY, ,ID, or CATEGORY,ID. A category and ID together deliberately produce a failure.\nIf omitted: Do not request a named diagnostic.\nConditions: The category-only lookup returns success. A full known pair reports a native failure even with no plot data.\nExample: configuration.",
          "taffish:cli": {
            "origin": "local",
            "short": "-fakeerror"
          }
        },
        {
          "id": "debug",
          "label": "Enable debugging groups",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "-debug"
          },
          "doc": "Purpose: Enable the release's default debug groups for a render.\nValue: A switch taking no following value.\nIf omitted: Use normally enabled groups.\nConditions: The parser also accepts repeated -debug. Use -debug_group for a specific group selection.\nExample: Enable -debug.",
          "taffish:cli": {
            "origin": "local",
            "short": "-debug"
          }
        },
        {
          "id": "group_list",
          "label": "List available report groups",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "-debug_group"
          },
          "doc": "Purpose: Print available debugging groups before loading a plot.\nValue: A switch taking no following value.\nIf omitted: Use configured and default groups.\nConditions: Pass no group value for this lookup. A later nonempty group selection can replace it. The error catalog and version queries take precedence.\nExample: Enable -debug_group.",
          "taffish:cli": {
            "origin": "local",
            "short": "-debug_group"
          }
        },
        {
          "id": "groups",
          "label": "Select diagnostic groups",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "-debug_group",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose groups for progress and debug reports.\nValue: One comma-separated list such as summary,timer. The program also accepts signed group names to add or remove.\nIf omitted: The normal reporting groups apply.\nConditions: An unknown group yields a configuration error. In this Perl release an explicit empty string or the string 0 lists all groups. A later value for -debug_group replaces an earlier one.\nExample: summary,timer.",
          "taffish:cli": {
            "origin": "local",
            "short": "-debug_group"
          }
        },
        {
          "id": "time",
          "label": "Report elapsed time",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-time"
          },
          "doc": "Purpose: Enable the timer debug group. The native names -timer and -timers have the same effect.\nValue: A switch taking no following value.\nIf omitted: Use the other selected reporting groups.\nConditions: View timing on stdout during a non-silent render. Clock values describe that run.\nExample: Enable -time.",
          "taffish:cli": {
            "origin": "local",
            "short": "-time"
          }
        },
        {
          "id": "ticks",
          "label": "Enable tick marks",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "-show_ticks"
          },
          "doc": "Purpose: Set the top-level switch that permits ticks to be drawn.\nValue: A switch taking no following value.\nIf omitted: Use tick settings from the configuration.\nConditions: The configuration must define tick positions and appearance.\nExample: Enable -show_ticks.",
          "taffish:cli": {
            "origin": "local",
            "short": "-show_ticks"
          }
        },
        {
          "id": "no_ticks",
          "label": "Hide tick marks",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "-noshow_ticks"
          },
          "doc": "Purpose: Disable the top-level tick display.\nValue: A switch taking no following value.\nIf omitted: Use the configuration's tick display.\nConditions: The sample SVG loses the numeric ticks, while the ideogram labels remain.\nExample: Enable -noshow_ticks.",
          "taffish:cli": {
            "origin": "local",
            "short": "-noshow_ticks"
          }
        },
        {
          "id": "tick_labels",
          "label": "Enable numeric tick labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "-show_tick_labels"
          },
          "doc": "Purpose: Enable labeling where the configuration defines ticks with labels.\nValue: A switch taking no following value.\nIf omitted: Use the configuration's tick label setting.\nConditions: Check numeric labels in the SVG. Ideogram names are controlled separately.\nExample: Enable -show_tick_labels.",
          "taffish:cli": {
            "origin": "local",
            "short": "-show_tick_labels"
          }
        },
        {
          "id": "no_tick_labels",
          "label": "Hide numeric tick labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "-noshow_tick_labels"
          },
          "doc": "Purpose: Disable numeric tick labels while preserving independently enabled ideogram labels.\nValue: A switch taking no following value.\nIf omitted: Use the configuration's label setting.\nConditions: To turn off both ticks and their labels, use the corresponding two switches.\nExample: Enable -noshow_tick_labels.",
          "taffish:cli": {
            "origin": "local",
            "short": "-noshow_tick_labels"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Routine progress, module and version reports, configuration dumps and many error messages are written here. -silent suppresses ordinary status and also suppresses configuration dumps. Color transformations can print additional data.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "images",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Rendered PNG and SVG files",
          "doc": "PNG is a raster and SVG is a vector representation of the same figure. The files are written under image.dir or -outputdir. Only outputs in the job directory or one non-hidden child are collected.",
          "outputBinding": {
            "glob": [
              "*.png",
              "*/*.png",
              "*.svg",
              "*/*.svg"
            ]
          }
        },
        {
          "id": "maps",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "HTML image maps",
          "doc": "HTML map fragments are produced when image_map_use is enabled. Read the map name, area coordinates and href attributes together with the matching image.",
          "outputBinding": {
            "glob": [
              "*.html",
              "*/*.html"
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
          "doc": "Routine progress, module and version reports, configuration dumps and many error messages are written here. -silent suppresses ordinary status and also suppresses configuration dumps. Color transformations can print additional data."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The usage synopsis and missing manual-viewer diagnostics are written here. Fatal plot failures may write explanatory text on stdout and a stack trace on stderr. Check the exit status before using an image."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form covers the named switches. Repeatable configuration overrides accept complete --param=PATH=VALUE words. The form emits one -debug switch and does not inspect configuration contents or substrings of path arguments."
        ],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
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
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Release-specific native queries, expected diagnostics, or data products as recorded for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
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
            "key": "project",
            "label": "Project inputs and configuration",
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "project_config"
              },
              {
                "input": "param"
              },
              {
                "input": "more_params"
              }
            ]
          },
          {
            "key": "inspect",
            "label": "Configuration and diagnostic lookups",
            "inputs": [
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              }
            ]
          },
          {
            "key": "output",
            "label": "Output locations and formats",
            "inputs": [
              {
                "input": "outdir"
              },
              {
                "input": "outname"
              },
              {
                "input": "png"
              },
              {
                "input": "no_png"
              },
              {
                "input": "svg"
              },
              {
                "input": "no_svg"
              },
              {
                "input": "imagemap"
              }
            ]
          },
          {
            "key": "colors",
            "label": "Palette and cache",
            "inputs": [
              {
                "input": "rebuild"
              },
              {
                "input": "static_cache"
              },
              {
                "input": "randomize"
              },
              {
                "input": "random_except"
              },
              {
                "input": "transform"
              },
              {
                "input": "transform_except"
              }
            ]
          },
          {
            "key": "query",
            "label": "Help, version and modules",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "modules"
              }
            ]
          },
          {
            "key": "reports",
            "label": "Messages and diagnostics",
            "inputs": [
              {
                "input": "silent"
              },
              {
                "input": "paranoid"
              },
              {
                "input": "no_paranoid"
              },
              {
                "input": "warnings"
              },
              {
                "input": "no_warnings"
              },
              {
                "input": "debug"
              },
              {
                "input": "groups"
              },
              {
                "input": "time"
              }
            ]
          },
          {
            "key": "display",
            "label": "Graphic elements",
            "inputs": [
              {
                "input": "ticks"
              },
              {
                "input": "no_ticks"
              },
              {
                "input": "tick_labels"
              },
              {
                "input": "no_tick_labels"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "modules",
            "label": "Check module versions",
            "doc": "Inspect every ok or missing row. The fixed image listed 35 working dependencies.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "modules"
              }
            ],
            "common": [
              {
                "input": "modules"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect every ok or missing row. The fixed image listed 35 working dependencies.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "modules"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-modules",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "modules"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "modules"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read the native version",
            "doc": "Read the engine version, date and Perl version on stdout.",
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
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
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
                "doc": "Read the engine version, date and Perl version on stdout.",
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
                                  "input": "modules"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "modules"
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
                                  "input": "manual"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "manual"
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
                                  "input": "error_menu"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "error_menu"
                                },
                                "value": true
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "error_key"
                        }
                      }
                    },
                    {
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "help",
            "label": "Read the command synopsis",
            "doc": "The release prints its native usage on stderr and exits 2. A CWL runner reports this as a failed job although the synopsis was printed.",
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
                "input": "modules"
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
                "doc": "The release prints its native usage on stderr and exits 2. A CWL runner reports this as a failed job although the synopsis was printed.",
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
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "modules"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "modules"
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
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "manual",
            "label": "Locate the manual",
            "doc": "The option requests the POD manual. This image reports missing perl-doc and a missing pager on stderr and exits 1. Read the versioned bin/circos POD for the full text.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "manual"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "manual"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The option requests the POD manual. This image reports missing perl-doc and a missing pager on stderr and exits 1. Read the versioned bin/circos POD for the full text.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "manual"
                    },
                    "value": true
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
                                  "input": "modules"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "modules"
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
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "manual"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "manual"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "groups",
            "label": "List reporting groups",
            "doc": "Read available group names and the marks for default debug groups. No configuration is required.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "group_list"
              },
              {
                "input": "modules"
              },
              {
                "input": "version"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "groups"
              }
            ],
            "common": [
              {
                "input": "group_list"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read available group names and the marks for default debug groups. No configuration is required.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "group_list"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "empty-value",
                "doc": "An explicit empty debug-group value prints the same list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": ""
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-groups",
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
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "modules"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "modules"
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
                                  "input": "manual"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "manual"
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
                                  "input": "error_menu"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "error_menu"
                                },
                                "value": true
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "error_key"
                        }
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "group_list"
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "group_list"
                                  },
                                  "value": true
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "groups"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "groups"
                              }
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "groups"
                                  },
                                  "value": ""
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "groups"
                                  },
                                  "value": "0"
                                }
                              ]
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "errors",
            "label": "Look up a diagnostic",
            "doc": "Read the error catalog before loading any configuration. A category lists its identifiers, a comma followed by an ID finds its categories, and a category/ID pair intentionally emits the native error.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "error_menu"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "error_key"
              }
            ],
            "common": [
              {
                "input": "error_menu"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the error catalog before loading any configuration. A category lists its identifiers, a comma followed by an ID finds its categories, and a category/ID pair intentionally emits the native error.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "error_menu"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "category",
                "doc": "List the configuration error identifiers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "error_key"
                    },
                    "value": "configuration"
                  }
                ]
              },
              {
                "key": "id",
                "doc": "Locate categories defining missing.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "error_key"
                    },
                    "value": ",missing"
                  }
                ]
              },
              {
                "key": "example-error",
                "doc": "Ask Circos to emit configuration,missing. The expected outcome is its diagnostic and a nonzero exit.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "error_key"
                    },
                    "value": "configuration,missing"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-errors",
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
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "modules"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "modules"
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
                                  "input": "manual"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "manual"
                                },
                                "value": true
                              }
                            ]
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
                                "input": "error_menu"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "error_menu"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "error_key"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "discover",
            "label": "Render from a prepared working directory",
            "doc": "Expose circos.conf and its relative data in the renderer's working directory or its documented search roots. Prepare circos.conf and circle.karyotype.txt together in the mounted working directory before starting the command. An empty job directory has no user configuration.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "groups"
              },
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "config"
              },
              {
                "input": "project_config"
              },
              {
                "input": "silent"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Expose circos.conf and its relative data in the renderer's working directory or its documented search roots. Prepare circos.conf and circle.karyotype.txt together in the mounted working directory before starting the command. An empty job directory has no user configuration.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              },
              {
                "key": "quiet",
                "doc": "Render the discovered project without ordinary stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "silent"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-discover",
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
                                          "input": "modules"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "modules"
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
                                          "input": "manual"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "manual"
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
                                          "input": "error_menu"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "error_menu"
                                        },
                                        "value": true
                                      }
                                    ]
                                  }
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "error_key"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "all",
                                        "args": [
                                          {
                                            "op": "defined",
                                            "ref": {
                                              "input": "group_list"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "group_list"
                                            },
                                            "value": true
                                          }
                                        ]
                                      },
                                      {
                                        "op": "not",
                                        "arg": {
                                          "op": "defined",
                                          "ref": {
                                            "input": "groups"
                                          }
                                        }
                                      }
                                    ]
                                  },
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "groups"
                                        }
                                      },
                                      {
                                        "op": "any",
                                        "args": [
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": ""
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": "0"
                                          }
                                        ]
                                      }
                                    ]
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "dump"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "dump"
                                    },
                                    "value": true
                                  }
                                ]
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "dump_key"
                                }
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "config"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "project_config"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "config",
            "label": "Render a staged configuration",
            "doc": "Stage circle.conf beside circle.karyotype.txt. The example displays two labeled toy regions, ArcA and ArcB. Bundled fonts and base image settings are resolved inside the release. Other projects can refer to arbitrary files if accessible.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "groups"
              },
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "project_config"
              },
              {
                "input": "param"
              },
              {
                "input": "more_params"
              },
              {
                "input": "outdir"
              },
              {
                "input": "outname"
              },
              {
                "input": "png"
              },
              {
                "input": "no_png"
              },
              {
                "input": "svg"
              },
              {
                "input": "no_svg"
              },
              {
                "input": "imagemap"
              },
              {
                "input": "rebuild"
              },
              {
                "input": "static_cache"
              },
              {
                "input": "randomize"
              },
              {
                "input": "random_except"
              },
              {
                "input": "transform"
              },
              {
                "input": "transform_except"
              },
              {
                "input": "silent"
              },
              {
                "input": "paranoid"
              },
              {
                "input": "no_paranoid"
              },
              {
                "input": "warnings"
              },
              {
                "input": "no_warnings"
              },
              {
                "input": "debug"
              },
              {
                "input": "time"
              },
              {
                "input": "ticks"
              },
              {
                "input": "no_ticks"
              },
              {
                "input": "tick_labels"
              },
              {
                "input": "no_tick_labels"
              }
            ],
            "common": [
              {
                "input": "config"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stage circle.conf beside circle.karyotype.txt. The example displays two labeled toy regions, ArcA and ArcB. Bundled fonts and base image settings are resolved inside the release. Other projects can refer to arbitrary files if accessible.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  }
                ]
              },
              {
                "key": "quiet",
                "doc": "Write graphics and suppress routine progress.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "silent"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "locate",
                "doc": "Print each resolved input path. For this example find the circle.karyotype.txt found in line in the io messages to identify the actual staged data file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": "io"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-config",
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
                                          "input": "modules"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "modules"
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
                                          "input": "manual"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "manual"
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
                                          "input": "error_menu"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "error_menu"
                                        },
                                        "value": true
                                      }
                                    ]
                                  }
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "error_key"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "all",
                                        "args": [
                                          {
                                            "op": "defined",
                                            "ref": {
                                              "input": "group_list"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "group_list"
                                            },
                                            "value": true
                                          }
                                        ]
                                      },
                                      {
                                        "op": "not",
                                        "arg": {
                                          "op": "defined",
                                          "ref": {
                                            "input": "groups"
                                          }
                                        }
                                      }
                                    ]
                                  },
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "groups"
                                        }
                                      },
                                      {
                                        "op": "any",
                                        "args": [
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": ""
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": "0"
                                          }
                                        ]
                                      }
                                    ]
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "dump"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "dump"
                                    },
                                    "value": true
                                  }
                                ]
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "dump_key"
                                }
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "config"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "project_config"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "project",
            "label": "Render a project with tracks and links",
            "doc": "Mount the entire example project under /data/project. Its etc/figure.conf uses assets/regions.txt, assets/track.txt and assets/links.txt to draw two ideograms, a histogram and a link. Textual paths are interpreted inside the container.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "project_config"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "groups"
              },
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "config"
              },
              {
                "input": "param"
              },
              {
                "input": "more_params"
              },
              {
                "input": "outdir"
              },
              {
                "input": "outname"
              },
              {
                "input": "png"
              },
              {
                "input": "no_png"
              },
              {
                "input": "svg"
              },
              {
                "input": "no_svg"
              },
              {
                "input": "imagemap"
              },
              {
                "input": "rebuild"
              },
              {
                "input": "static_cache"
              },
              {
                "input": "randomize"
              },
              {
                "input": "random_except"
              },
              {
                "input": "transform"
              },
              {
                "input": "transform_except"
              },
              {
                "input": "silent"
              },
              {
                "input": "paranoid"
              },
              {
                "input": "no_paranoid"
              },
              {
                "input": "warnings"
              },
              {
                "input": "no_warnings"
              },
              {
                "input": "debug"
              },
              {
                "input": "time"
              },
              {
                "input": "ticks"
              },
              {
                "input": "no_ticks"
              },
              {
                "input": "tick_labels"
              },
              {
                "input": "no_tick_labels"
              }
            ],
            "common": [
              {
                "input": "project_config"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Mount the entire example project under /data/project. Its etc/figure.conf uses assets/regions.txt, assets/track.txt and assets/links.txt to draw two ideograms, a histogram and a link. Textual paths are interpreted inside the container.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "project_config"
                    },
                    "value": "/data/project/etc/figure.conf"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the layered figure with the base tracks.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "project_config"
                    },
                    "value": "/data/project/etc/figure.conf"
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "tracks"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-project",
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
                                          "input": "modules"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "modules"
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
                                          "input": "manual"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "manual"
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
                                          "input": "error_menu"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "error_menu"
                                        },
                                        "value": true
                                      }
                                    ]
                                  }
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "error_key"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "all",
                                        "args": [
                                          {
                                            "op": "defined",
                                            "ref": {
                                              "input": "group_list"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "group_list"
                                            },
                                            "value": true
                                          }
                                        ]
                                      },
                                      {
                                        "op": "not",
                                        "arg": {
                                          "op": "defined",
                                          "ref": {
                                            "input": "groups"
                                          }
                                        }
                                      }
                                    ]
                                  },
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "groups"
                                        }
                                      },
                                      {
                                        "op": "any",
                                        "args": [
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": ""
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": "0"
                                          }
                                        ]
                                      }
                                    ]
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "dump"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "dump"
                                    },
                                    "value": true
                                  }
                                ]
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "dump_key"
                                }
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "project_config"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "formats",
            "label": "Choose the raster and vector formats",
            "doc": "Use an extensionless output base to control format with switches. A name containing .png can still force a raster, and disabling both writers falls back to PNG.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "outname"
              },
              {
                "input": "png"
              },
              {
                "input": "no_svg"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "groups"
              },
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "project_config"
              },
              {
                "input": "no_png"
              },
              {
                "input": "svg"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "outname"
              },
              {
                "input": "png"
              },
              {
                "input": "no_svg"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an extensionless output base to control format with switches. A name containing .png can still force a raster, and disabling both writers falls back to PNG.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "bitmap"
                  },
                  {
                    "ref": {
                      "input": "png"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_svg"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "vector",
                "doc": "Write only vector.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "vector"
                  },
                  {
                    "ref": {
                      "input": "no_png"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "svg"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "suffix",
                "doc": "With vector.png as the name and SVG requested, the release writes both vector.png and vector.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "vector.png"
                  },
                  {
                    "ref": {
                      "input": "no_png"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "svg"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "fallback",
                "doc": "Both switches off with an extensionless name still writes fallback.png.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "fallback"
                  },
                  {
                    "ref": {
                      "input": "no_png"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_svg"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-formats",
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
                                          "input": "modules"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "modules"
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
                                          "input": "manual"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "manual"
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
                                          "input": "error_menu"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "error_menu"
                                        },
                                        "value": true
                                      }
                                    ]
                                  }
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "error_key"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "all",
                                        "args": [
                                          {
                                            "op": "defined",
                                            "ref": {
                                              "input": "group_list"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "group_list"
                                            },
                                            "value": true
                                          }
                                        ]
                                      },
                                      {
                                        "op": "not",
                                        "arg": {
                                          "op": "defined",
                                          "ref": {
                                            "input": "groups"
                                          }
                                        }
                                      }
                                    ]
                                  },
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "groups"
                                        }
                                      },
                                      {
                                        "op": "any",
                                        "args": [
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": ""
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": "0"
                                          }
                                        ]
                                      }
                                    ]
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "dump"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "dump"
                                    },
                                    "value": true
                                  }
                                ]
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "dump_key"
                                }
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "config"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "project_config"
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
                                "input": "png"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "png"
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
                                "input": "no_png"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "no_png"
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
                                "input": "svg"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "svg"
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
                                "input": "no_svg"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "no_svg"
                              },
                              "value": true
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "destination",
            "label": "Choose a writable output location",
            "doc": "The destination directory must already exist. A relative output is resolved below the native working directory. This example writes named.png and named.svg in that directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "outdir"
              },
              {
                "input": "outname"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "groups"
              },
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "project_config"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "outdir"
              },
              {
                "input": "outname"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The destination directory must already exist. A relative output is resolved below the native working directory. This example writes named.png and named.svg in that directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "named"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-destination",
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
                                          "input": "modules"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "modules"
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
                                          "input": "manual"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "manual"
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
                                          "input": "error_menu"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "error_menu"
                                        },
                                        "value": true
                                      }
                                    ]
                                  }
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "error_key"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "all",
                                        "args": [
                                          {
                                            "op": "defined",
                                            "ref": {
                                              "input": "group_list"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "group_list"
                                            },
                                            "value": true
                                          }
                                        ]
                                      },
                                      {
                                        "op": "not",
                                        "arg": {
                                          "op": "defined",
                                          "ref": {
                                            "input": "groups"
                                          }
                                        }
                                      }
                                    ]
                                  },
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "groups"
                                        }
                                      },
                                      {
                                        "op": "any",
                                        "args": [
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": ""
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": "0"
                                          }
                                        ]
                                      }
                                    ]
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "dump"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "dump"
                                    },
                                    "value": true
                                  }
                                ]
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "dump_key"
                                }
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "config"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "project_config"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "outdir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "outname"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "override",
            "label": "Change configuration settings",
            "doc": "Use PATH=VALUE for one setting. The example file plain.conf has an unstarred image radius. Additional overrides can use any number of individually encoded --param=PATH=VALUE words. A starred setting inside an included configuration can take precedence.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "param"
              },
              {
                "input": "outname"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "groups"
              },
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "project_config"
              },
              {
                "input": "more_params"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "param"
              },
              {
                "input": "outname"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use PATH=VALUE for one setting. The example file plain.conf has an unstarred image radius. Additional overrides can use any number of individually encoded --param=PATH=VALUE words. A starred setting inside an included configuration can take precedence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "plain.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "param"
                    },
                    "value": "image/radius=100p"
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "small"
                  }
                ]
              },
              {
                "key": "several",
                "doc": "Render a 200 by 200 image and hide both region names and numeric tick labels using three ordered overrides.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "plain.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "param"
                    },
                    "value": "image/radius=100p"
                  },
                  {
                    "ref": {
                      "input": "more_params"
                    },
                    "value": [
                      "--param=ideogram/show_label=no",
                      "--param=show_tick_labels=no"
                    ]
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "multi"
                  }
                ]
              },
              {
                "key": "starred",
                "doc": "The circle.conf fixture keeps its starred 140p radius. The result stays 280 by 280 despite the CLI radius setting.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "param"
                    },
                    "value": "image/radius=100p"
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "starred"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-override",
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
                                          "input": "modules"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "modules"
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
                                          "input": "manual"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "manual"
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
                                          "input": "error_menu"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "error_menu"
                                        },
                                        "value": true
                                      }
                                    ]
                                  }
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "error_key"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "all",
                                        "args": [
                                          {
                                            "op": "defined",
                                            "ref": {
                                              "input": "group_list"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "group_list"
                                            },
                                            "value": true
                                          }
                                        ]
                                      },
                                      {
                                        "op": "not",
                                        "arg": {
                                          "op": "defined",
                                          "ref": {
                                            "input": "groups"
                                          }
                                        }
                                      }
                                    ]
                                  },
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "groups"
                                        }
                                      },
                                      {
                                        "op": "any",
                                        "args": [
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": ""
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": "0"
                                          }
                                        ]
                                      }
                                    ]
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "dump"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "dump"
                                    },
                                    "value": true
                                  }
                                ]
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "dump_key"
                                }
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "config"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "project_config"
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "param"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "more_params"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "more_params"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "dump",
            "label": "Inspect effective configuration without drawing",
            "doc": "Read the post-merge configuration on stdout before image creation. When -silent and -cdump are combined the command can succeed without printing a dump.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "dump"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "groups"
              },
              {
                "input": "project_config"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "silent"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "dump"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the post-merge configuration on stdout before image creation. When -silent and -cdump are combined the command can succeed without printing a dump.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "dump"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "subtree",
                "doc": "Restrict the dump to radius inside image.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "dump_key"
                    },
                    "value": "image:radius"
                  }
                ]
              },
              {
                "key": "silent",
                "doc": "Demonstrate the empty stdout produced by a silent selective dump.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "dump_key"
                    },
                    "value": "image/radius"
                  },
                  {
                    "ref": {
                      "input": "silent"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dump",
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
                              "op": "not",
                              "arg": {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "modules"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "modules"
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
                                      "input": "manual"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "manual"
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
                                      "input": "error_menu"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "error_menu"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "error_key"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "group_list"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "group_list"
                                        },
                                        "value": true
                                      }
                                    ]
                                  },
                                  {
                                    "op": "not",
                                    "arg": {
                                      "op": "defined",
                                      "ref": {
                                        "input": "groups"
                                      }
                                    }
                                  }
                                ]
                              },
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "groups"
                                    }
                                  },
                                  {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "groups"
                                        },
                                        "value": ""
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "groups"
                                        },
                                        "value": "0"
                                      }
                                    ]
                                  }
                                ]
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "config"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "project_config"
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
                                "input": "dump"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "dump"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "dump_key"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "ticks",
            "label": "Check marks and labels",
            "doc": "Use the SVG text and line elements to distinguish tick labels from the ideogram names. The supplied configuration defines ticks every 20 units.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "ticks"
              },
              {
                "input": "tick_labels"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "groups"
              },
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "project_config"
              },
              {
                "input": "no_ticks"
              },
              {
                "input": "no_tick_labels"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "ticks"
              },
              {
                "input": "tick_labels"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the SVG text and line elements to distinguish tick labels from the ideogram names. The supplied configuration defines ticks every 20 units.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "ticks"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tick_labels"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "off",
                "doc": "Hide ticks and their numeric labels while preserving ArcA and ArcB.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_ticks"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_tick_labels"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ticks",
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
                                          "input": "modules"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "modules"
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
                                          "input": "manual"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "manual"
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
                                          "input": "error_menu"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "error_menu"
                                        },
                                        "value": true
                                      }
                                    ]
                                  }
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "error_key"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "all",
                                        "args": [
                                          {
                                            "op": "defined",
                                            "ref": {
                                              "input": "group_list"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "group_list"
                                            },
                                            "value": true
                                          }
                                        ]
                                      },
                                      {
                                        "op": "not",
                                        "arg": {
                                          "op": "defined",
                                          "ref": {
                                            "input": "groups"
                                          }
                                        }
                                      }
                                    ]
                                  },
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "groups"
                                        }
                                      },
                                      {
                                        "op": "any",
                                        "args": [
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": ""
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": "0"
                                          }
                                        ]
                                      }
                                    ]
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "dump"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "dump"
                                    },
                                    "value": true
                                  }
                                ]
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "dump_key"
                                }
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "config"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "project_config"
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
                                "input": "ticks"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "ticks"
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
                                "input": "no_ticks"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "no_ticks"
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
                                "input": "tick_labels"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tick_labels"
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
                                "input": "no_tick_labels"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "no_tick_labels"
                              },
                              "value": true
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "maps",
            "label": "Create and inspect an HTML image map",
            "doc": "Enable image_map_use and supply URLs on plotted elements to make clickable areas. In links.conf four polygon areas target two relative links. With an extensionless plot base the configured arcs.html is written as arcs.html.html.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "outname"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "groups"
              },
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "project_config"
              },
              {
                "input": "param"
              },
              {
                "input": "imagemap"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "outname"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable image_map_use and supply URLs on plotted elements to make clickable areas. In links.conf four polygon areas target two relative links. With an extensionless plot base the configured arcs.html is written as arcs.html.html.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "links.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "linked"
                  }
                ]
              },
              {
                "key": "no-urls",
                "doc": "Enable a map without defining element URLs. The expected HTML contains an empty map.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "param"
                    },
                    "value": "image/image_map_use=yes"
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "map"
                  }
                ]
              },
              {
                "key": "flag-alone",
                "doc": "Observe that -imagemap alone on circle.conf produces the graphics and no HTML.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "imagemap"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outname"
                    },
                    "value": "flagged"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-maps",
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
                                          "input": "modules"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "modules"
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
                                          "input": "manual"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "manual"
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
                                          "input": "error_menu"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "error_menu"
                                        },
                                        "value": true
                                      }
                                    ]
                                  }
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "error_key"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "all",
                                        "args": [
                                          {
                                            "op": "defined",
                                            "ref": {
                                              "input": "group_list"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "group_list"
                                            },
                                            "value": true
                                          }
                                        ]
                                      },
                                      {
                                        "op": "not",
                                        "arg": {
                                          "op": "defined",
                                          "ref": {
                                            "input": "groups"
                                          }
                                        }
                                      }
                                    ]
                                  },
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "groups"
                                        }
                                      },
                                      {
                                        "op": "any",
                                        "args": [
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": ""
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": "0"
                                          }
                                        ]
                                      }
                                    ]
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "dump"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "dump"
                                    },
                                    "value": true
                                  }
                                ]
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "dump_key"
                                }
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "config"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "project_config"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphics",
              "html"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Control render diagnostics",
            "doc": "Set the reporting groups or measure elapsed time. Verify the produced figure separately from the amount of text.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "debug"
              },
              {
                "input": "groups"
              },
              {
                "input": "time"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "project_config"
              },
              {
                "input": "paranoid"
              },
              {
                "input": "no_paranoid"
              },
              {
                "input": "warnings"
              },
              {
                "input": "no_warnings"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "debug"
              },
              {
                "input": "groups"
              },
              {
                "input": "time"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set the reporting groups or measure elapsed time. Verify the produced figure separately from the amount of text.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": "summary,timer"
                  },
                  {
                    "ref": {
                      "input": "time"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "checks",
                "doc": "Enable the paranoid configuration and optional warnings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "paranoid"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "warnings"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "disable",
                "doc": "Disable these two optional settings on the same valid input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_paranoid"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_warnings"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "last-group",
                "doc": "The later -debug_group summary selects a group and continues rendering.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "group_list"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": "summary"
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
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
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
                                          "input": "modules"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "modules"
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
                                          "input": "manual"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "manual"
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
                                          "input": "error_menu"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "error_menu"
                                        },
                                        "value": true
                                      }
                                    ]
                                  }
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "error_key"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "all",
                                        "args": [
                                          {
                                            "op": "defined",
                                            "ref": {
                                              "input": "group_list"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "group_list"
                                            },
                                            "value": true
                                          }
                                        ]
                                      },
                                      {
                                        "op": "not",
                                        "arg": {
                                          "op": "defined",
                                          "ref": {
                                            "input": "groups"
                                          }
                                        }
                                      }
                                    ]
                                  },
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "groups"
                                        }
                                      },
                                      {
                                        "op": "any",
                                        "args": [
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": ""
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": "0"
                                          }
                                        ]
                                      }
                                    ]
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "dump"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "dump"
                                    },
                                    "value": true
                                  }
                                ]
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "dump_key"
                                }
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "config"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "project_config"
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
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "groups"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "time"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "time"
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
                                "input": "paranoid"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "paranoid"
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
                                "input": "no_paranoid"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "no_paranoid"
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
                                "input": "warnings"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "warnings"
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
                                "input": "no_warnings"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "no_warnings"
                              },
                              "value": true
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "palette",
            "label": "Transform or retain selected colors",
            "doc": "Compare the figure geometry separately from palette changes. Random transformations can vary between runs. Use only one transform when interpreting colors.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "randomize"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "groups"
              },
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "project_config"
              },
              {
                "input": "random_except"
              },
              {
                "input": "transform"
              },
              {
                "input": "transform_except"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "randomize"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compare the figure geometry separately from palette changes. Random transformations can vary between runs. Use only one transform when interpreting colors.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "randomize"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "keep",
                "doc": "Preserve white and black during randomization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "random_except"
                    },
                    "value": "white,black"
                  }
                ]
              },
              {
                "key": "transform",
                "doc": "Use the WMMN transform for all named colors.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "transform"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "transform-keep",
                "doc": "Preserve white and black in the alternative palette.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "transform_except"
                    },
                    "value": "white,black"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-palette",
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
                                          "input": "modules"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "modules"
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
                                          "input": "manual"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "manual"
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
                                          "input": "error_menu"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "error_menu"
                                        },
                                        "value": true
                                      }
                                    ]
                                  }
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "error_key"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "all",
                                        "args": [
                                          {
                                            "op": "defined",
                                            "ref": {
                                              "input": "group_list"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "group_list"
                                            },
                                            "value": true
                                          }
                                        ]
                                      },
                                      {
                                        "op": "not",
                                        "arg": {
                                          "op": "defined",
                                          "ref": {
                                            "input": "groups"
                                          }
                                        }
                                      }
                                    ]
                                  },
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "groups"
                                        }
                                      },
                                      {
                                        "op": "any",
                                        "args": [
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": ""
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": "0"
                                          }
                                        ]
                                      }
                                    ]
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "dump"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "dump"
                                    },
                                    "value": true
                                  }
                                ]
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "dump_key"
                                }
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "config"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "project_config"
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
                                "input": "randomize"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "randomize"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "random_except"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "transform"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "transform"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "transform_except"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "cache",
            "label": "Inspect palette-cache allocation",
            "doc": "Rebuild the temporary color cache and inspect messages from the cache group. The PNG and SVG are the figure deliverables.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "groups"
              },
              {
                "input": "rebuild"
              },
              {
                "input": "static_cache"
              },
              {
                "input": "modules"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              },
              {
                "input": "version"
              },
              {
                "input": "error_menu"
              },
              {
                "input": "error_key"
              },
              {
                "input": "group_list"
              },
              {
                "input": "dump"
              },
              {
                "input": "dump_key"
              },
              {
                "input": "project_config"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "groups"
              },
              {
                "input": "rebuild"
              },
              {
                "input": "static_cache"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Rebuild the temporary color cache and inspect messages from the cache group. The PNG and SVG are the figure deliverables.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "circle.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": "cache"
                  },
                  {
                    "ref": {
                      "input": "rebuild"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "static_cache"
                    },
                    "value": true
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
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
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
                                          "input": "modules"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "modules"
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
                                          "input": "manual"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "manual"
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
                                          "input": "error_menu"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "error_menu"
                                        },
                                        "value": true
                                      }
                                    ]
                                  }
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "error_key"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "all",
                                        "args": [
                                          {
                                            "op": "defined",
                                            "ref": {
                                              "input": "group_list"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "group_list"
                                            },
                                            "value": true
                                          }
                                        ]
                                      },
                                      {
                                        "op": "not",
                                        "arg": {
                                          "op": "defined",
                                          "ref": {
                                            "input": "groups"
                                          }
                                        }
                                      }
                                    ]
                                  },
                                  {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "groups"
                                        }
                                      },
                                      {
                                        "op": "any",
                                        "args": [
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": ""
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "groups"
                                            },
                                            "value": "0"
                                          }
                                        ]
                                      }
                                    ]
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "dump"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "dump"
                                    },
                                    "value": true
                                  }
                                ]
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "dump_key"
                                }
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "config"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "project_config"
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
                                "input": "rebuild"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "rebuild"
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
                                "input": "static_cache"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "static_cache"
                              },
                              "value": true
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphics",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Routine progress, module and version reports, configuration dumps and many error messages are written here. -silent suppresses ordinary status and also suppresses configuration dumps. Color transformations can print additional data.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The usage synopsis and missing manual-viewer diagnostics are written here. Fatal plot failures may write explanatory text on stdout and a stack trace on stderr. Check the exit status before using an image.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          },
          {
            "key": "graphics",
            "label": "Circular figure files",
            "doc": "Inspect PNG pixel dimensions or SVG groups, paths and text. The output base, enabled formats and filename all affect which files are written. A failed job can leave a partial SVG.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ],
            "output": "images"
          },
          {
            "key": "html",
            "label": "HTML map and clickable regions",
            "doc": "A map requires image_map_use. Entries require assigned URLs. The map is an HTML fragment referencing coordinates on the image; a successful file can contain zero areas. An explicitly configured map name ending in .html can acquire another .html suffix when the plot base has no .html.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ],
            "output": "maps"
          },
          {
            "key": "cache",
            "label": "Palette cache",
            "doc": "The renderer can store a runtime-specific color-list cache in its temporary directory or configured color_cache_dir. A reused cache can be rebuilt explicitly.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/circos",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Configuration.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Modules.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/lib/Circos/Debug.pm",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/precedence-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "Named form tasks cover the core plot and diagnostic interfaces. Required configuration structure, the availability of referenced files, and writable destinations require runtime verification. The form does not enumerate the Circos configuration language."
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
      "id": "#gddiag",
      "class": "CommandLineTool",
      "label": "Draw a palette and font diagnostic",
      "doc": "Generate the GD color and font chart. With no arguments it reads the installed diagnostic configuration and writes gddiag.png in the working directory. It does not need a karyotype or project file.",
      "baseCommand": [
        "taf-circos",
        "gddiag"
      ],
      "inputs": [
        {
          "id": "gd_config",
          "label": "Palette diagnostic configuration",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-configfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use settings for the GD diagnostic image. -conf is a documented abbreviation.\nValue: A readable text file defining colors, fonts, margins and sample sizes.\nIf omitted: The helper searches for a configuration and normally finds /opt/circos/etc/gddiag.conf.\nConditions: At the native CLI an unreadable supplied path can fall back to the installed configuration. A missing staged CWL File is rejected by the runner first.\nExample: diagnostic.conf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-configfile"
          }
        },
        {
          "id": "root",
          "label": "Diagnostic image root",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-output_file_root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the prefix of the GD diagnostic PNG.\nValue: One writable filename root, optionally below an existing directory.\nIf omitted: The installed configuration uses gddiag, producing gddiag.png.\nConditions: The helper appends .png literally. A root ending in .png produces .png.png and an existing file may be replaced.\nExample: palette.",
          "taffish:cli": {
            "origin": "local",
            "short": "-output_file_root"
          }
        },
        {
          "id": "size",
          "label": "Color swatch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-colsize"
          },
          "doc": "Purpose: Change the color patch dimension in the diagnostic matrix.\nValue: An integer in pixels. Use a positive practical size for the rendered matrix.\nIf omitted: The installed configuration sets colsize to 8.\nConditions: Changing this size changes the image dimensions. Keep room for the palette and font rows.\nExample: 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-colsize"
          }
        },
        {
          "id": "alpha",
          "label": "Show alpha swatches",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-alpha"
          },
          "doc": "Purpose: Draw nested alpha samples in each color patch.\nValue: A switch taking no following value.\nIf omitted: Use plain swatches unless enabled in configuration.\nConditions: This CLI spelling is a switch. There is no numeric alpha argument to this flag.\nExample: Enable -alpha.",
          "taffish:cli": {
            "origin": "local",
            "short": "-alpha"
          }
        },
        {
          "id": "verbose",
          "label": "Set the verbose counter",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-verbose"
          },
          "doc": "Purpose: Enable the parsed verbose option for the helper.\nValue: A switch taking no following value.\nIf omitted: Leave the counter unset unless the configuration supplies it.\nConditions: The release copies it into the configuration. No additional output channel is guaranteed by this option alone.\nExample: Enable -verbose.",
          "taffish:cli": {
            "origin": "local",
            "short": "-verbose"
          }
        },
        {
          "id": "debug",
          "label": "Set the first diagnostics level",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-debug"
          },
          "doc": "Purpose: Increment the native debug count once.\nValue: A switch taking no following value.\nIf omitted: No command-line increment is applied.\nConditions: One occurrence draws the chart. The configuration dump requires a count greater than one.\nExample: Enable -debug.",
          "taffish:cli": {
            "origin": "local",
            "short": "-debug"
          }
        },
        {
          "id": "debug_again",
          "label": "Increment GD debug again",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-debug"
          },
          "doc": "Purpose: Add a second native -debug occurrence to inspect the merged configuration before drawing.\nValue: A switch taking no following value.\nIf omitted: Only the first requested debug flag, if any, is emitted.\nConditions: Enable both debug fields for the dump. This extra field alone contributes one occurrence.\nExample: Enable -debug.",
          "taffish:cli": {
            "origin": "local",
            "short": "-debug"
          }
        },
        {
          "id": "help",
          "label": "Read the GD helper synopsis",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-help"
          },
          "doc": "Purpose: Print the diagnostic helper's command-line usage.\nValue: A switch taking no following value.\nIf omitted: Proceed to draw the diagnostic chart.\nConditions: The packaged query writes usage to stderr and exits 2.\nExample: Enable -help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-help"
          }
        },
        {
          "id": "manual",
          "label": "Request the GD helper manual",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-man"
          },
          "doc": "Purpose: Ask Pod::Usage for the helper manual.\nValue: A switch taking no following value.\nIf omitted: Proceed with the requested work.\nConditions: The fixed image lacks perl-doc and its pager. The query exits 1 and reports the missing reader on stderr.\nExample: Enable -man.",
          "taffish:cli": {
            "origin": "local",
            "short": "-man"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the color allocation, PNG name and GD version here. Two -debug occurrences also print merged configuration values.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "png_chart",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Palette diagnostic PNG",
          "doc": "The helper always appends .png to its output_file_root.",
          "outputBinding": {
            "glob": [
              "*.png",
              "*/*.png"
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
          "doc": "Read the color allocation, PNG name and GD version here. Two -debug occurrences also print merged configuration values."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Usage and manual-viewer diagnostics appear here."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "All eight option names are represented. The form emits up to two -debug occurrences and one -verbose occurrence. The native parser accepts further repetitions of these counters."
        ],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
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
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Release-specific native queries, expected diagnostics, or data products as recorded for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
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
            "key": "project",
            "label": "Project inputs and configuration",
            "inputs": [
              {
                "input": "gd_config"
              }
            ]
          },
          {
            "key": "output",
            "label": "Output locations and formats",
            "inputs": [
              {
                "input": "root"
              }
            ]
          },
          {
            "key": "display",
            "label": "Graphic elements",
            "inputs": [
              {
                "input": "size"
              },
              {
                "input": "alpha"
              }
            ]
          },
          {
            "key": "reports",
            "label": "Messages and diagnostics",
            "inputs": [
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "debug_again"
              }
            ]
          },
          {
            "key": "query",
            "label": "Help, version and modules",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "manual"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "draw",
            "label": "Draw the default diagnostic",
            "doc": "Run the helper with its packaged settings. Inspect gddiag.png for the available color and font samples.",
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
                "input": "manual"
              },
              {
                "input": "gd_config"
              },
              {
                "input": "root"
              },
              {
                "input": "size"
              },
              {
                "input": "alpha"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "debug_again"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the helper with its packaged settings. Inspect gddiag.png for the available color and font samples.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              },
              {
                "key": "appearance",
                "doc": "Supply a readable diagnostic configuration, request alpha samples and set swatches to 10 pixels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gd_config"
                    },
                    "value": {
                      "class": "File",
                      "location": "diagnostic.conf"
                    }
                  },
                  {
                    "ref": {
                      "input": "size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "alpha"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "root"
                    },
                    "value": "palette"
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
                "key": "double-extension",
                "doc": "A root of chart.png produces chart.png.png.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "root"
                    },
                    "value": "chart.png"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-draw",
                "severity": "error",
                "assert": {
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
                              "input": "manual"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "manual"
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
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/etc/gddiag.conf",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/gd/stdout",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "chart"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/etc/gddiag.conf",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/gd/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "debug",
            "label": "Inspect the diagnostic configuration",
            "doc": "Enable both occurrences of -debug. Inspect the merged state on stdout and the generated diagnostic image.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "debug"
              },
              {
                "input": "debug_again"
              },
              {
                "input": "help"
              },
              {
                "input": "manual"
              }
            ],
            "common": [
              {
                "input": "debug"
              },
              {
                "input": "debug_again"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable both occurrences of -debug. Inspect the merged state on stdout and the generated diagnostic image.",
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
                      "input": "debug_again"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-debug",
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
                                  "input": "manual"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "manual"
                                },
                                "value": true
                              }
                            ]
                          }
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
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "debug_again"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "debug_again"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/etc/gddiag.conf",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/gd/stdout",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "chart"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/etc/gddiag.conf",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/gd/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "help",
            "label": "Read the GD usage",
            "doc": "Read stderr for the native synopsis. The fixed helper exits 2.",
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
                "doc": "Read stderr for the native synopsis. The fixed helper exits 2.",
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
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/etc/gddiag.conf",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/gd/stdout",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/etc/gddiag.conf",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/gd/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "manual",
            "label": "Locate the GD manual",
            "doc": "The packaged full-manual request exits 1 and reports an unavailable POD viewer. The fixed source retains the manual.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "manual"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "manual"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The packaged full-manual request exits 1 and reports an unavailable POD viewer. The fixed source retains the manual.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "manual"
                    },
                    "value": true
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
                            "input": "manual"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "manual"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/etc/gddiag.conf",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/gd/stdout",
                  "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/etc/gddiag.conf",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/gd/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the color allocation, PNG name and GD version here. Two -debug occurrences also print merged configuration values.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/etc/gddiag.conf",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/gd/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Usage and manual-viewer diagnostics appear here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/etc/gddiag.conf",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/gd/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "chart",
            "label": "GD swatches and font samples",
            "doc": "Read the named PNG and the allocation and GD-version messages. Its dimensions depend on the colors, fonts, margins and colsize.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/gddiag",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/etc/gddiag.conf",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/gd/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ],
            "output": "png_chart"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "All eight option names are represented. The form emits up to two -debug occurrences and one -verbose occurrence. The native parser accepts further repetitions of these counters."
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
      "id": "#list-modules",
      "class": "CommandLineTool",
      "label": "List modules named in the installed source",
      "doc": "Read the sorted unique module names used in the distribution's Perl source. This packaged script locates the sources relative to its own installed directory.",
      "baseCommand": [
        "taf-circos",
        "list.modules"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A source-derived list, one module per line. For load status and versions choose circos -modules.",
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
          "doc": "A source-derived list, one module per line. For load status and versions choose circos -modules."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Runtime diagnostics appear here on failure."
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
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/installed-list-modules/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Release-specific native queries, expected diagnostics, or data products as recorded for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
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
            "key": "run",
            "label": "List modules named in the installed source",
            "doc": "Read the sorted unique module names used in the distribution's Perl source. This packaged script locates the sources relative to its own installed directory.",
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
                "doc": "Read the sorted unique module names used in the distribution's Perl source. This packaged script locates the sources relative to its own installed directory.",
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
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/installed-list-modules/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/installed-names/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A source-derived list, one module per line. For load status and versions choose circos -modules.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/installed-list-modules/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/installed-names/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Runtime diagnostics appear here on failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/installed-list-modules/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/installed-names/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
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
      "id": "#test-modules",
      "class": "CommandLineTool",
      "label": "Find the supported module checker",
      "doc": "Read the compatibility script's pointer to circos -modules. Run that separate Circos query to obtain actual status.",
      "baseCommand": [
        "taf-circos",
        "test.modules"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "An informational message naming circos -modules.",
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
          "doc": "An informational message naming circos -modules."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Runtime diagnostics appear here on failure."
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
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/test.modules"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Release-specific native queries, expected diagnostics, or data products as recorded for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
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
            "key": "run",
            "label": "Find the supported module checker",
            "doc": "Read the compatibility script's pointer to circos -modules. Run that separate Circos query to obtain actual status.",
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
                "doc": "Read the compatibility script's pointer to circos -modules. Run that separate Circos query to obtain actual status.",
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
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/test.modules",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/retired-check/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "An informational message naming circos -modules.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/test.modules",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/retired-check/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Runtime diagnostics appear here on failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/upstream/bin/test.modules",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/retired-check/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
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
      "id": "#smoke",
      "class": "CommandLineTool",
      "label": "Test the packaged renderer",
      "doc": "Render a two-region example in a fresh subdirectory of TMPDIR, ordinarily /tmp. The script checks both nonempty PNG and SVG files and prints the PNG path. To retain them, the runtime must provide a writable persistent TMPDIR.",
      "baseCommand": [
        "taf-circos",
        "taf-circos-smoke"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The path of the sample PNG inside the container. The default temporary outputs disappear with the container.",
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
          "doc": "The path of the sample PNG inside the container. The default temporary outputs disappear with the container."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Runtime diagnostics appear here on failure."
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
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-smoke"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Release-specific native queries, expected diagnostics, or data products as recorded for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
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
            "key": "run",
            "label": "Test the packaged renderer",
            "doc": "Render a two-region example in a fresh subdirectory of TMPDIR, ordinarily /tmp. The script checks both nonempty PNG and SVG files and prints the PNG path. To retain them, the runtime must provide a writable persistent TMPDIR.",
            "kind": "analysis",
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
                "doc": "Render a two-region example in a fresh subdirectory of TMPDIR, ordinarily /tmp. The script checks both nonempty PNG and SVG files and prints the PNG path. To retain them, the runtime must provide a writable persistent TMPDIR.",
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
              "diagnostics",
              "temporary"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-smoke",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/smoke/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The path of the sample PNG inside the container. The default temporary outputs disappear with the container.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-smoke",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/smoke/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Runtime diagnostics appear here on failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-smoke",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/smoke/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "temporary",
            "label": "Two temporary graphics",
            "doc": "circos.png and circos.svg are created under TMPDIR/taf-circos-smoke-PID. The script retains that subdirectory within its runtime. Default CWL output capture receives only the printed path.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/source/package/docker/taf-circos-smoke",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/probe-02/smoke/stdout",
              "../../../../../../logs/bio/tools/circos/0.69-10-r1/rev-1/native-check-01/result.json"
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
    }
  ]
}
