{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "repository": "https://github.com/taffish/autodock-vina",
    "name": "autodock-vina",
    "version": "1.2.7-r1",
    "command": "taf-autodock-vina"
  },
  "taffish:revision": 3,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged autodock-vina 1.2.7-r1 release supplies the package launcher, vina and vina_split. This descriptor contains 3 processes. Each process records its parameter, usage and result coverage.",
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a packaged command or inspect the launcher",
      "doc": "The launcher uses Vina by default. For Vina's own help choose the Vina entry or use the wrapper separator before --help. Choose vina_split to split saved models. The exact packaging version is 1.2.7-r1. A CWL File is staged by a reference runner; the execution backend must be able to see the staged path. Raw string paths and names embedded in configuration files are never staged by this description. A relative result name is resolved in the command's execution directory. Use a fresh working directory, reserve report.txt for stdout and check the declared output patterns. With the plain launcher an ordinarily quoted filename containing a space can arrive as two arguments. The CWL bindings use Core's word encoder.",
      "baseCommand": [
        "taf-autodock-vina"
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read the package help",
          "doc": "Purpose: Print the tagged TAFFISH launcher help, including the list of container commands.\nValue: A switch with no accompanying argument.\nIf omitted: The command does not request this report.\nConditions: Use this query on its own. It needs no input files.\nExample: Enable --help on this entry.",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read the package identity",
          "doc": "Purpose: Print the launcher name, packaging version, kind and repository.\nValue: A switch with no accompanying argument.\nIf omitted: The command does not request this report.\nConditions: Use this query on its own. It needs no input files.\nExample: Enable --version on this entry.",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        },
        {
          "id": "compile",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Inspect the default generated shell",
          "doc": "Purpose: Print the shell generated for the default Vina invocation. The launcher stops after compilation.\nValue: A switch with no accompanying argument.\nIf omitted: The command does not request this report.\nConditions: Use this query on its own. It needs no input files.\nExample: Enable --compile on this entry.",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--compile"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--compile"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "Read report.txt in the CWL output. Named results and stderr are separate.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These tasks take named resources or no input. They consume no stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The selected task determines whether stdout carries help, accounting or molecular data. CWL captures it as report.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect this stream together with exit status and actual artifacts."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Direct pass-through of arbitrary programs, arbitrary tail arguments and pipes are outside this form. Use the explicit entries for the six advertised executables."
        ],
        "missingOutputs": [
          "Only standard output is collected by CWL. Output files and process diagnostics are described separately."
        ],
        "basis": "Published App tag 9e538ee4f34957d08241604824687e4b74e2d4c6, both OCI package inventories, and the available offline ARM64 observations."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-20",
          "scope": [
            "Tagged help and fixed release contents, with the runtime boundaries specified for each task."
          ],
          "evidence": "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md"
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
                "input": "compile"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the package help",
            "doc": "Print the tagged TAFFISH launcher help, including the list of container commands. Read stdout. This query requires no files and does not write a named result.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This task uses the listed resources or no data. No stdin is required."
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
                "doc": "Supply the inputs for this named task. Choosing the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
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
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the tagged TAFFISH launcher help, including the list of container commands. Read stdout. This query requires no files and does not write a named result.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "version",
            "label": "Read the package identity",
            "doc": "Print the launcher name, packaging version, kind and repository. Read stdout. This query requires no files and does not write a named result.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This task uses the listed resources or no data. No stdin is required."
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
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this named task. Choosing the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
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
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the launcher name, packaging version, kind and repository. Read stdout. This query requires no files and does not write a named result.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "compile",
            "label": "Inspect the default generated shell",
            "doc": "Print the shell generated for the default Vina invocation. The launcher stops after compilation. Read stdout. This query requires no files and does not write a named result.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This task uses the listed resources or no data. No stdin is required."
            },
            "inputs": [
              {
                "input": "compile"
              }
            ],
            "common": [
              {
                "input": "compile"
              }
            ],
            "rules": [
              {
                "key": "select-compile",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "compile"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this named task. Choosing the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the shell generated for the default Vina invocation. The launcher stops after compilation. Read stdout. This query requires no files and does not write a named result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "compile"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect report.txt when this description is run through CWL. With the package CLI, read standard output directly.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Program diagnostics",
            "doc": "Check stderr and exit status. An informational or accounting message can also be on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "results": "partial",
          "bindings": "complete",
          "basis": "Coverage refers to the named tasks and fields. File contents, filesystem identity, available resources and other native modes require separate checks."
        }
      }
    },
    {
      "id": "#vina",
      "class": "CommandLineTool",
      "label": "Inspect Vina or replay an existing configuration",
      "doc": "Use explicit vina to reach upstream Vina 1.2.7. A first-token wrapper --help or --version describes TAFFISH. The packaged examples containing --log are rejected by this binary with exit 1. Keep native stdout and stderr, and inspect any actual PDBQT files. A CWL File is staged by a reference runner; the execution backend must be able to see the staged path. Raw string paths and names embedded in configuration files are never staged by this description. A relative result name is resolved in the command's execution directory. Use a fresh working directory, reserve report.txt for stdout and check the declared output patterns. With the plain launcher an ordinarily quoted filename containing a space can arrive as two arguments. The CWL bindings use Core's word encoder.",
      "baseCommand": [
        "taf-autodock-vina",
        "vina"
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "List native options",
          "doc": "Purpose: Print the short option inventory from the native Vina executable.\nValue: A switch with no accompanying argument.\nIf omitted: The command does not request this report.\nConditions: Use this query on its own. It needs no input files.\nExample: Enable --help on this entry.",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "advanced_help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "List the extended option inventory",
          "doc": "Purpose: Print the release's extended option help, including options absent from the short listing.\nValue: A switch with no accompanying argument.\nIf omitted: The command does not request this report.\nConditions: Use this query on its own. It needs no input files.\nExample: Enable --help_advanced on this entry.",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help_advanced"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--help_advanced"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read the native Vina version",
          "doc": "Purpose: Print AutoDock Vina v1.2.7.\nValue: A switch with no accompanying argument.\nIf omitted: The command does not request this report.\nConditions: Use this query on its own. It needs no input files.\nExample: Enable --version on this entry.",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "config",
          "type": [
            "null",
            "string"
          ],
          "label": "Existing Vina configuration",
          "doc": "Purpose: Load the options from an existing Vina configuration file.\nValue: A readable native plain-text configuration for this release. For isolated CWL use an existing backend-visible absolute path. Its referenced inputs must also be resolvable from the command's execution directory.\nIf omitted: Vina uses options from argv; a run requesting data still needs the relevant inputs.\nConditions: For the replay example start with an already verified single-input configuration, with complete resources and no output filename conflict.\nExample: archive/run.conf.",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "out",
          "type": [
            "null",
            "string"
          ],
          "label": "Named models file",
          "doc": "Purpose: Select a destination for models created by the existing single-input configuration.\nValue: One writable backend path for a PDBQT file.\nIf omitted: Native single-input output naming is based on the input ligand path unless the configuration sets it.\nConditions: The example assumes a configuration with no output option and a distinct unused filename. Other native modes have different results.\nExample: replayed.pdbqt.",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--out"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "Read report.txt in the CWL output. Named results and stderr are separate.",
          "outputBinding": {
            "glob": "report.txt"
          }
        },
        {
          "id": "model_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "PDBQT files in the job output root",
          "doc": "Collect newly written .pdbqt files in a clean CWL execution directory. Other locations are outside this glob. A leading dot makes a filename hidden and excludes it from this pattern.",
          "outputBinding": {
            "glob": "*.pdbqt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These tasks take named resources or no input. They consume no stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The selected task determines whether stdout carries help, accounting or molecular data. CWL captures it as report.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect this stream together with exit status and actual artifacts."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form accepts an existing complete configuration. Native search-space construction, scoring settings, bulk screening and advanced tuning are outside the structured tasks. --help_advanced lists the release options."
        ],
        "missingOutputs": [
          "Static CWL patterns collect ordinary, non-hidden matching files at the top level of the job output directory. Files written beside staged inputs, outside that root, in subdirectories, with a leading dot or with other suffixes require separate handling."
        ],
        "basis": "Published App tag 9e538ee4f34957d08241604824687e4b74e2d4c6, both OCI package inventories, and the available offline ARM64 observations."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-20",
          "scope": [
            "Tagged help and fixed release contents, with the runtime boundaries specified for each task."
          ],
          "evidence": "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md"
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
                "input": "advanced_help"
              },
              {
                "input": "version"
              },
              {
                "input": "config"
              },
              {
                "input": "out"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "List native options",
            "doc": "Print the short option inventory from the native Vina executable. Read stdout. This query requires no files and does not write a named result.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This task uses the listed resources or no data. No stdin is required."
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
                "doc": "Supply the inputs for this named task. Choosing the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "advanced_help"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "version"
                        }
                      }
                    }
                  ]
                },
                "doc": "For this usage, select --help alone; omit --help_advanced and --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the short option inventory from the native Vina executable. Read stdout. This query requires no files and does not write a named result.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "advanced_help",
            "label": "List the extended option inventory",
            "doc": "Print the release's extended option help, including options absent from the short listing. Read stdout. This query requires no files and does not write a named result.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This task uses the listed resources or no data. No stdin is required."
            },
            "inputs": [
              {
                "input": "advanced_help"
              }
            ],
            "common": [
              {
                "input": "advanced_help"
              }
            ],
            "rules": [
              {
                "key": "select-advanced_help",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "advanced_help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this named task. Choosing the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              },
              {
                "key": "single-query-report",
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "version"
                        }
                      }
                    }
                  ]
                },
                "doc": "For this usage, select --help_advanced alone; omit --help and --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the release's extended option help, including options absent from the short listing. Read stdout. This query requires no files and does not write a named result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "advanced_help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "version",
            "label": "Read the native Vina version",
            "doc": "Print AutoDock Vina v1.2.7. Read stdout. This query requires no files and does not write a named result.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This task uses the listed resources or no data. No stdin is required."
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
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this named task. Choosing the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              },
              {
                "key": "single-query-report",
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "advanced_help"
                        }
                      }
                    }
                  ]
                },
                "doc": "For this usage, select --version alone; omit --help and --help_advanced. To request another report, select its corresponding usage.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print AutoDock Vina v1.2.7. Read stdout. This query requires no files and does not write a named result.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "replay",
            "label": "Replay an archived single-input configuration",
            "doc": "Use a previously verified Vina 1.2.7 single-input configuration from your own archive. Restore its matching files and working directory, use a fresh destination, and inspect the PDBQT together with stdout and stderr. The form was checked for binding; a fresh docking calculation was outside the offline file-format tests.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This task uses the listed resources or no data. No stdin is required."
            },
            "inputs": [
              {
                "input": "config"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "out"
              }
            ],
            "rules": [
              {
                "key": "select-replay",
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
                            "input": "config"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "config"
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
                            "input": "out"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "out"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this named task. Choosing the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a previously verified Vina 1.2.7 single-input configuration from your own archive. Restore its matching files and working directory, use a fresh destination, and inspect the PDBQT together with stdout and stderr. The form was checked for binding; a fresh docking calculation was outside the offline file-format tests.",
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
                    "value": "archive/run.conf"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "replayed.pdbqt"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "models"
            ],
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect report.txt when this description is run through CWL. With the package CLI, read standard output directly.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Program diagnostics",
            "doc": "Check stderr and exit status. An informational or accounting message can also be on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "models",
            "label": "Models from the existing configuration",
            "doc": "For the described single-input generation task, inspect the PDBQT at the explicit output path. A completed configuration and its matching resources are prerequisites. Report text alone does not establish the presence or meaning of models.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ],
            "pathFrom": {
              "input": "out"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "config"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "config"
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
                        "input": "out"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "out"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "results": "partial",
          "bindings": "complete",
          "basis": "Coverage refers to the named tasks and fields. File contents, filesystem identity, available resources and other native modes require separate checks."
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
      "id": "#split",
      "class": "CommandLineTool",
      "label": "Split an existing PDBQT into model files",
      "doc": "Read an existing multi-model PDBQT. The splitter extracts model text and does not recalculate coordinates. Numbered ligand files and optional flexible-side-chain files are distinct from the status lines. A CWL File is staged by a reference runner; the execution backend must be able to see the staged path. Raw string paths and names embedded in configuration files are never staged by this description. A relative result name is resolved in the command's execution directory. Use a fresh working directory, reserve report.txt for stdout and check the declared output patterns. With the plain launcher an ordinarily quoted filename containing a space can arrive as two arguments. The CWL bindings use Core's word encoder.",
      "baseCommand": [
        "taf-autodock-vina",
        "vina_split"
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read the splitter help",
          "doc": "Purpose: Print the native PDBQT splitter option list.\nValue: A switch with no accompanying argument.\nIf omitted: The command does not request this report.\nConditions: Use this query on its own. It needs no input files.\nExample: Enable --help on this entry.",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read the splitter version",
          "doc": "Purpose: Print AutoDock Vina PDBQT Split v1.2.7.\nValue: A switch with no accompanying argument.\nIf omitted: The command does not request this report.\nConditions: Use this query on its own. It needs no input files.\nExample: Enable --version on this entry.",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "input",
          "type": [
            "null",
            "File"
          ],
          "label": "Saved PDBQT model file",
          "doc": "Purpose: Read an already generated PDBQT containing one or more model records.\nValue: One readable filename. Each model body may contain ligand text and flexible residue records.\nIf omitted: A data run exits 1 with Missing input. Help and version do not need it.\nConditions: Use a dedicated directory and verify it contains the expected MODEL/ENDMDL blocks. A missing file reports the path on stderr.\nExample: models.pdbqt.",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--input"
          }
        },
        {
          "id": "ligand_prefix",
          "type": [
            "null",
            "string"
          ],
          "label": "Ligand filename prefix",
          "doc": "Purpose: Choose the beginning of each extracted ligand filename.\nValue: A writable prefix. Filenames use the one-based input block position, padded to the width of the total block count, followed by .pdbqt.\nIf omitted: A lowercase .pdbqt suffix is stripped from the input path before _ligand_ is appended; this writes beside the input.\nConditions: Absolute prefixes use their chosen directory. Relative prefixes use the execution directory. Equal prefixes let side-chain output overwrite ligand output for the same block; pre-existing matching files are overwritten and higher stale numbers remain.\nExample: frame_.",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--ligand",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--ligand"
          }
        },
        {
          "id": "flex_prefix",
          "type": [
            "null",
            "string"
          ],
          "label": "Flexible-residue filename prefix",
          "doc": "Purpose: Choose where flexible side-chain text is written when present in an input model.\nValue: A writable prefix. Filenames use the one-based input block position, padded to the width of the total block count, followed by .pdbqt.\nIf omitted: A lowercase .pdbqt suffix is stripped from the input path before _flex_ is appended; a ligand-only fixture produces no flexible-residue files.\nConditions: Absolute prefixes use their chosen directory. Relative prefixes use the execution directory. Equal prefixes let side-chain output overwrite ligand output for the same block; pre-existing matching files are overwritten and higher stale numbers remain.\nExample: side_.",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--flex",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--flex"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "Read report.txt in the CWL output. Named results and stderr are separate.",
          "outputBinding": {
            "glob": "report.txt"
          }
        },
        {
          "id": "split_models",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Split model files in the job output root",
          "doc": "The CWL result groups both series in one array. Identify each entry by its actual basename, prefix and input-block index. The array can list flexible files before ligand files. Use ordinary relative prefixes such as frame_ and side_ in the clean execution directory. The pattern excludes files written beside a staged input or in a separate directory. A leading dot makes a filename hidden and excludes it from this pattern.",
          "outputBinding": {
            "glob": "*.pdbqt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These tasks take named resources or no input. They consume no stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The selected task determines whether stdout carries help, accounting or molecular data. CWL captures it as report.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect this stream together with exit status and actual artifacts."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Static CWL patterns collect ordinary, non-hidden matching files at the top level of the job output directory. Files written beside staged inputs, outside that root, in subdirectories, with a leading dot or with other suffixes require separate handling."
        ],
        "basis": "Published App tag 9e538ee4f34957d08241604824687e4b74e2d4c6, both OCI package inventories, and the available offline ARM64 observations."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-20",
          "scope": [
            "Tagged help and fixed release contents, with the runtime boundaries specified for each task."
          ],
          "evidence": "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md"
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
                "input": "input"
              },
              {
                "input": "ligand_prefix"
              },
              {
                "input": "flex_prefix"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the splitter help",
            "doc": "Print the native PDBQT splitter option list. Read stdout. This query requires no files and does not write a named result.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This task uses the listed resources or no data. No stdin is required."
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
                "doc": "Supply the inputs for this named task. Choosing the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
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
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native PDBQT splitter option list. Read stdout. This query requires no files and does not write a named result.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "version",
            "label": "Read the splitter version",
            "doc": "Print AutoDock Vina PDBQT Split v1.2.7. Read stdout. This query requires no files and does not write a named result.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This task uses the listed resources or no data. No stdin is required."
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
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this named task. Choosing the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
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
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print AutoDock Vina PDBQT Split v1.2.7. Read stdout. This query requires no files and does not write a named result.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "split",
            "label": "Extract saved model bodies with default names",
            "doc": "With the ordinary CLI, supply a writable input directory. The two ligand-only example blocks produce models_ligand_1.pdbqt and models_ligand_2.pdbqt beside models.pdbqt. A CWL runner can stage the input elsewhere or read-only. Select explicit output prefixes for durable CWL results.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This task uses the listed resources or no data. No stdin is required."
            },
            "inputs": [
              {
                "input": "input"
              }
            ],
            "common": [
              {
                "input": "input"
              }
            ],
            "rules": [
              {
                "key": "select-split",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "input"
                  }
                },
                "doc": "Supply the inputs for this named task. Choosing the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "With the ordinary CLI, supply a writable input directory. The two ligand-only example blocks produce models_ligand_1.pdbqt and models_ligand_2.pdbqt beside models.pdbqt. A CWL runner can stage the input elsewhere or read-only. Select explicit output prefixes for durable CWL results.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "models.pdbqt"
                    }
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "ligands",
              "flex"
            ],
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "prefix",
            "label": "Choose output prefixes before splitting",
            "doc": "Use an existing models.pdbqt and two distinct relative prefixes in a clean working directory. The two ligand-only example blocks create frame_1.pdbqt and frame_2.pdbqt. With no flexible residue records the side_ series is empty. Under CWL read the split_models output array for the actual files.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This task uses the listed resources or no data. No stdin is required."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "ligand_prefix"
              },
              {
                "input": "flex_prefix"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "ligand_prefix"
              },
              {
                "input": "flex_prefix"
              }
            ],
            "rules": [
              {
                "key": "select-prefix",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "ligand_prefix"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "ligand_prefix"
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
                            "input": "flex_prefix"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "flex_prefix"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "different",
                      "refs": [
                        {
                          "input": "ligand_prefix"
                        },
                        {
                          "input": "flex_prefix"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this named task. Choosing the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
                  "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing models.pdbqt and two distinct relative prefixes in a clean working directory. The two ligand-only example blocks create frame_1.pdbqt and frame_2.pdbqt. With no flexible residue records the side_ series is empty. Under CWL read the split_models output array for the actual files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "models.pdbqt"
                    }
                  },
                  {
                    "ref": {
                      "input": "ligand_prefix"
                    },
                    "value": "frame_"
                  },
                  {
                    "ref": {
                      "input": "flex_prefix"
                    },
                    "value": "side_"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "ligands",
              "flex"
            ],
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect report.txt when this description is run through CWL. With the package CLI, read standard output directly.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Program diagnostics",
            "doc": "Check stderr and exit status. An informational or accounting message can also be on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ]
          },
          {
            "key": "ligands",
            "label": "Numbered ligand model files",
            "doc": "For two ligand-only blocks in models.pdbqt the suffixes are 1.pdbqt and 2.pdbqt. MODEL labels 41 and 17 still yield indices 1 and 2. Ten blocks yield 01 through 10. An empty or flex-only block occupies its index and may leave a gap in this series. Split files drop the outer MODEL/ENDMDL lines. Check the actual files in their destination.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "input"
              }
            }
          },
          {
            "key": "flex",
            "label": "Numbered flexible-side-chain files when present",
            "doc": "A block with flexible residue records produces a file with the same input-position index as its ligand counterpart, if any. A printed prefix alone does not imply any files exist. An empty input can succeed with both series empty.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/autodock-vina/blob/9e538ee4f34957d08241604824687e4b74e2d4c6/docs/help.md",
              "https://ghcr.io/v2/taffish/autodock-vina/manifests/sha256:83aaedbc1a15a2ece8a8dd07aacd84b45d08c4d4eaf55e44be178f6fd674b0b1"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "input"
              }
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Coverage refers to the named tasks and fields. File contents, filesystem identity, available resources and other native modes require separate checks."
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
