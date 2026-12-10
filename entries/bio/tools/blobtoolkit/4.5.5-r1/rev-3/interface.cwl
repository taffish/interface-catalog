{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 3,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged blobtoolkit 4.5.5-r1 release supplies the package launcher, BlobTools2 commands, btk and package helpers, API/Viewer and the Rust BlobTk companion. This descriptor contains 24 processes. Each process records its parameter, usage and result coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/blobtoolkit",
    "name": "blobtoolkit",
    "version": "4.5.5-r1",
    "command": "taf-blobtoolkit"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a BlobToolKit command",
      "doc": "The default launcher runs blobtools; that invocation prints a command menu and exits 1 without a subcommand. Choose #create to build a dataset, #filter to export a subset, #validate to check its JSON, and #view or #host for visualization. A bare non-option such as create dispatches an executable by that name; use the explicit blobtools subcommand form.",
      "baseCommand": [
        "taf-blobtoolkit"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the packaged TAFFISH help, including supported AMD64 wrapper calls.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read version information",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -89,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the packaging version and repository, including the -r1 release suffix.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --version for the documented read version information request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        },
        {
          "id": "compile",
          "label": "Inspect the generated launcher",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -88,
            "prefix": "--compile"
          },
          "doc": "Purpose: Print the compiled shell text for the default blobtools route without starting the program.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --compile for the documented inspect the generated launcher request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compile"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other observed native spellings outside these typed tasks: --output, --param, --platform, --table."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
            "key": "menu",
            "label": "Show the default command inventory",
            "doc": "Give no inputs. Read the BlobTools2 command list on stdout and its usage diagnostic on stderr. This release exits 1 in this form.",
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
                "doc": "Give no inputs. Read the BlobTools2 command list on stdout and its usage diagnostic on stderr. This release exits 1 in this form.",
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "compile"
                        }
                      }
                    }
                  ]
                },
                "doc": "To display the default menu, leave --help, --version and --compile off.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-default/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the packaged TAFFISH help, including supported AMD64 wrapper calls.",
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
                "doc": "Read the packaged TAFFISH help, including supported AMD64 wrapper calls.",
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "compile"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/launcher-01/wrapper-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the packaging version and repository, including the -r1 release suffix.",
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
                "doc": "Read the packaging version and repository, including the -r1 release suffix.",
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
                          "input": "compile"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/launcher-01/wrapper-version/stdout.txt"
            ]
          },
          {
            "key": "compile",
            "label": "Inspect the generated launcher",
            "doc": "Print the compiled shell text for the default blobtools route without starting the program.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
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
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the compiled shell text for the default blobtools route without starting the program.",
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
            "rules": [
              {
                "key": "select-compile",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "compile"
                      },
                      "value": true
                    },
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/launcher-01/compile-default/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
      "id": "#blobtools",
      "class": "CommandLineTool",
      "label": "Navigate the BlobTools2 CLI",
      "doc": "Choose create, add, replace, filter, remove, validate, view or host by their named entries. btk blobtools forwards the same arguments to this executable.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtools"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the BlobTools2 menu and examples.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read version information",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -89,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the installed Python CLI identity, blobtoolkit v4.5.4. The package tag and wrapper report 4.5.5-r1.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --version for the documented read version information request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
            "key": "menu",
            "label": "List Python CLI tasks",
            "doc": "Leave input empty to print the menu with exit 1. Use --help to obtain the full menu with status 0.",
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
                "doc": "Leave input empty to print the menu with exit 1. Use --help to obtain the full menu with status 0.",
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
                "doc": "For the no-argument menu, leave --help and --version off. Use the help task for the full help screen.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-default/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the BlobTools2 menu and examples.",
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
                "doc": "Read the BlobTools2 menu and examples.",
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the installed Python CLI identity, blobtoolkit v4.5.4. The package tag and wrapper report 4.5.5-r1.",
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
                "doc": "Read the installed Python CLI identity, blobtoolkit v4.5.4. The package tag and wrapper report 4.5.5-r1.",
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-version/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-help/stdout.txt"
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
      "id": "#create",
      "class": "CommandLineTool",
      "label": "BlobTools2 create",
      "doc": "Build the indexed BlobDir files consumed by filter, validate, view and host. A fresh destination avoids changing an existing dataset.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtools",
        "create"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Compute length, GC fraction and unresolved base counts for records indexed by the first whitespace-delimited header token.\nValue: One plain or gzip-compressed FASTA assembly.\nIf omitted: No sequence fields are computed from FASTA.\nConditions: Use unique identifiers and at least one A, T, W, C, G or S per record. Duplicate IDs reuse their first position and last sequence. A record containing only uncounted characters raises division by zero.\nExample: Use assembly.fa in the Create a BlobDir from assembly FASTA example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "intervals",
          "label": "Interval field table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--bedtsv",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Create length, position and named numeric fields from per-record intervals.\nValue: A headered TSV with identifier, start and end in columns 1–3, followed by numeric field columns.\nIf omitted: No interval fields are loaded from this file.\nConditions: Length is end minus start for a full-record row. Use a row per record for the single-file task.\nExample: Use full.tsv in the Create a BlobDir from an interval table example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bedtsv"
          }
        },
        {
          "id": "intervaldir",
          "label": "Directory of interval tables",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--bedtsvdir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a collection of related .tsv files with full-record and optional windowed data.\nValue: One directory; files share naming conventions for full and window tables.\nIf omitted: No directory is scanned for interval tables.\nConditions: The shortest filename is chosen as the full table. Use only related files and confirm their order and fields.\nExample: Use raw-data in the Create from a directory of interval tables example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bedtsvdir"
          }
        },
        {
          "id": "legacy",
          "label": "Legacy BlobDB",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--blobdb",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Import BlobTools v1 assembly, coverage and taxonomy from a legacy JSON document.\nValue: A readable v1 blobDB JSON with record order, assembly name, library and taxonomy structures.\nIf omitted: No legacy fields are imported.\nConditions: This packaged add implementation fetches identifiers first. A bare create --blobdb on an empty destination fails; provide a matching FASTA in the same call or start with established identifiers in identical order.\nExample: Use legacy.json in the Import a legacy BlobDB with established identifiers example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--blobdb"
          }
        },
        {
          "id": "meta",
          "label": "Dataset metadata YAML",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--meta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Populate assembly, taxon and optional reads metadata from the supplied mapping.\nValue: A local .yaml file using this version's metadata keys.\nIf omitted: New FASTA-only datasets get basic metadata. Full validation requires assembly.accession, assembly.prefix and taxon.name.\nConditions: When --replace, metadata and FASTA or BED coincide, the program removes visible existing entries in the destination before applying the new metadata. Choose an empty disposable destination. Unknown keys can then fail after prior files were deleted.\nExample: Use info.yaml in the Create a BlobDir from assembly FASTA example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--meta"
          }
        },
        {
          "id": "destination",
          "label": "New BlobDir name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1100,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the dataset directory to generate.\nValue: A fresh writable directory name, such as AssemblyBlobDir.\nIf omitted: Data creation requires a destination.\nConditions: If a path already exists, create shares the add implementation and can modify existing metadata. Check the directory and use a new name.\nExample: Use AssemblyBlobDir in the Create a BlobDir from assembly FASTA example."
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the full released create usage and options.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_blobdir",
          "label": "Created BlobDir",
          "doc": "A directory containing meta.json, identifiers.json and per-field JSON. The CWL collector matches new directories ending in BlobDir in the job working directory.",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "outputBinding": {
            "glob": [
              "*BlobDir"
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The Python command shares add's parser. Further data additions are described at #add; other file import options remain listed in the release help.",
          "Other observed native spellings outside these typed tasks: --bed, --beddir, --bitscore, --busco, --cov, --create, --evalue, --hit-count, --hits, --hits-cols, --key, --link, --pileup-args, --replace, --skip-link-test, --synonyms, --taxdump, --taxid, --taxrule, --text, --text-cols, --text-delimiter, --text-header, --text-no-array, --threads, --trnascan, --update-plot."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "fasta"
              },
              {
                "input": "intervals"
              },
              {
                "input": "intervaldir"
              },
              {
                "input": "legacy"
              },
              {
                "input": "meta"
              },
              {
                "input": "destination"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "fasta",
            "label": "Create a BlobDir from assembly FASTA",
            "doc": "Provide a uniquely named assembly and a fresh directory. Inspect identifiers.json, length.json, gc.json and ncount.json in matching order. gc counts G,C,S over A,T,W,G,C,S, rounded to four decimals, and ncount includes all other symbols. Meta records scaffold count and total span. The Rust creator counted 3 unresolved symbols in GCSWATN where this Python creator counted 1.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "destination"
              },
              {
                "input": "meta"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "destination"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a uniquely named assembly and a fresh directory. Inspect identifiers.json, length.json, gc.json and ncount.json in matching order. gc counts G,C,S over A,T,W,G,C,S, rounded to four decimals, and ncount includes all other symbols. Meta records scaffold count and total span. The Rust creator counted 3 unresolved symbols in GCSWATN where this Python creator counted 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "AssemblyBlobDir"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Provide a uniquely named assembly and a fresh directory. Inspect identifiers.json, length.json, gc.json and ncount.json in matching order. gc counts G,C,S over A,T,W,G,C,S, rounded to four decimals, and ncount includes all other symbols. Meta records scaffold count and total span. The Rust creator counted 3 unresolved symbols in GCSWATN where this Python creator counted 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "AssemblyBlobDir"
                  },
                  {
                    "ref": {
                      "input": "meta"
                    },
                    "value": {
                      "class": "File",
                      "location": "info.yaml"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fasta",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "destination"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "intervals"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "intervaldir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "legacy"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "blobdir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/create/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/files/inputs/assembly.fa",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/files/output/PyDir/ncount.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/files/output/RustDir/ncount.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/validate-rust-dir/stdout.txt"
            ]
          },
          {
            "key": "intervals",
            "label": "Create a BlobDir from an interval table",
            "doc": "Give the headered interval file and a new directory. Full-record lengths come from end minus start, and named data columns become field files. Confirm the resulting identifiers and lengths.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "intervals"
              },
              {
                "input": "destination"
              }
            ],
            "common": [
              {
                "input": "intervals"
              },
              {
                "input": "destination"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the headered interval file and a new directory. Full-record lengths come from end minus start, and named data columns become field files. Confirm the resulting identifiers and lengths.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "intervals"
                    },
                    "value": {
                      "class": "File",
                      "location": "full.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "IntervalsBlobDir"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-intervals",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "intervals"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "destination"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "intervaldir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "legacy"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "meta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "blobdir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/create-bedtsv/command.json"
            ]
          },
          {
            "key": "interval-directory",
            "label": "Create from a directory of interval tables",
            "doc": "Choose the folder of related TSVs and a fresh output directory. The shortest filename is treated as the full table; windowed tables share the naming scheme.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "intervaldir"
              },
              {
                "input": "destination"
              }
            ],
            "common": [
              {
                "input": "intervaldir"
              },
              {
                "input": "destination"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the folder of related TSVs and a fresh output directory. The shortest filename is treated as the full table; windowed tables share the naming scheme.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "intervaldir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "raw-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "WindowsBlobDir"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-interval-directory",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "intervaldir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "destination"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "intervals"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "legacy"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "meta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "blobdir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/create-bed-directory/stdout.txt"
            ]
          },
          {
            "key": "legacy",
            "label": "Import a legacy BlobDB with established identifiers",
            "doc": "Supply the assembly in exactly the legacy record order, the v1 database, and a fresh directory. FASTA establishes identifiers before legacy fields are read. The example supplies taxonomy for three records and no coverage libraries. Read bestsumorder_phylum.json with its keys and the identifiers, then inspect any duplicate-field warnings. The help's standalone --blobdb example fails on an empty directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "legacy"
              },
              {
                "input": "destination"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "legacy"
              },
              {
                "input": "destination"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the assembly in exactly the legacy record order, the v1 database, and a fresh directory. FASTA establishes identifiers before legacy fields are read. The example supplies taxonomy for three records and no coverage libraries. Read bestsumorder_phylum.json with its keys and the identifiers, then inspect any duplicate-field warnings. The help's standalone --blobdb example fails on an empty directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "legacy"
                    },
                    "value": {
                      "class": "File",
                      "location": "legacy.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "LegacyBlobDir"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-legacy",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "legacy"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "destination"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "intervals"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "intervaldir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "meta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "blobdir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/import-v1-with-identifiers/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/files/inputs/legacy.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/files/snapshots/legacy/bestsumorder_phylum.json"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Print the full released create usage and options.",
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
                "doc": "Print the full released create usage and options.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "intervals"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "intervaldir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "legacy"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "meta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "destination"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt"
            ]
          },
          {
            "key": "blobdir",
            "label": "Created BlobDir",
            "doc": "A directory containing meta.json, identifiers.json and per-field JSON. The CWL collector matches new directories ending in BlobDir in the job working directory.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-create-help/stdout.txt"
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
      "id": "#add",
      "class": "CommandLineTool",
      "label": "BlobTools2 add",
      "doc": "Add fields in an existing BlobDir. Inspect the original version's add parser, which also implements create and replace. Direct edits and caches use on-disk paths. To remove fields select #remove. Replace plus --meta with FASTA or BED can delete visible files before validation.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtools",
        "add"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Compute length, GC fraction and unresolved base counts for records indexed by the first whitespace-delimited header token.\nValue: One plain or gzip-compressed FASTA assembly.\nIf omitted: No sequence fields are computed from FASTA.\nConditions: Use unique identifiers and at least one A, T, W, C, G or S per record. Duplicate IDs reuse their first position and last sequence. A record containing only uncounted characters raises division by zero.\nExample: Use assembly.fa in the Add FASTA-derived fields example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "busco",
          "label": "BUSCO or Compleasm full table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--busco",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Import existing completeness results as a per-record field.\nValue: A supported BUSCO or Compleasm full table with producer, version, lineage size, column names and record identifiers.\nIf omitted: No BUSCO field or lineage-specific completeness information is added.\nConditions: This command reads completed results. The header lineage count supplies the summary denominator even when a filter retains one assembly record. Compare file producer/version, Sequence IDs, category keys and the metadata count. A three-row table can have a four-member lineage. Python recognizes the exact Fragmented label, counts repeated group IDs for D and derives S=C-D. Use exact assembly identifiers. With record rA, Python accepted rA:1-4 for BUSCO 5.4.7 but rejected it for Compleasm 0.2.6. Removing a trailing underscore and digits is a whole-table fallback and can disrupt a previously exact ID. Check group IDs and producer-specific status spellings in the original table. Duplicate fragments gave S=-2, a declared total smaller than observed groups gave M=-2, and a zero denominator failed at summary time.\nExample: Use full_table.tsv in the Add BUSCO outcomes example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--busco"
          }
        },
        {
          "id": "alignment",
          "label": "Read alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--cov",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Derive per-record coverage from matching reference alignments.\nValue: One coordinate-sorted, readable BAM. The upstream help also lists SAM and CRAM; execution evidence here is BAM.\nIf omitted: No alignment-derived coverage field is added.\nConditions: Reference names must agree with identifiers.json. A missing adjacent index may be created and removed by this path. Provide a writable staging directory or a usable index.\nExample: Use reads.bam in the Add coverage from mapped reads example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cov"
          },
          "secondaryFiles": [
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": ".bai",
              "required": false
            }
          ]
        },
        {
          "id": "hits",
          "label": "Scored similarity hits",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--hits",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign taxonomy to assembly records from tab-separated similarity results.\nValue: One prepared tabular file with query identifier, subject taxid and ID, bitscore, query start/end and E-value as described by the column map.\nIf omitted: No taxonomic hits are loaded.\nConditions: Match input record IDs and provide the taxonomy resource. A four-column input can reach a coordinate calculation with a missing position and fail in this version.\nExample: Use hits-full.tsv in the Add scored taxonomy assignments example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hits"
          }
        },
        {
          "id": "taxdump",
          "label": "Taxonomy directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--taxdump",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Resolve taxon numbers and their ancestral named ranks for hit or metadata import.\nValue: An NCBI new_taxdump directory with nodes.dmp, names.dmp and taxidlineage.dmp, or an existing compatible taxdump.json.\nIf omitted: Taxonomy-free tasks need no database. Taxonomy import needs a prepared resource.\nConditions: Uncached parsing writes taxdump.json beside the source files, so a fresh taxonomy must be writable. A precomputed cache is read preferentially.\nExample: Use taxdump in the Add scored taxonomy assignments example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxdump"
          }
        },
        {
          "id": "columns",
          "label": "Hit column map",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--hits-cols",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Specify exactly how numbered columns map to fields used by the parser.\nValue: One comma-separated, one-based column=field list with no added shell quotes.\nIf omitted: Native order uses 1=qseqid,2=staxids,3=bitscore,5=sseqid,10=qstart,11=qend,14=evalue.\nConditions: A standard 12-column BLAST report has different meanings. Confirm actual source column names, bounds and taxids.\nExample: Use 1=qseqid,2=staxids,3=bitscore,4=sseqid,5=qstart,6=qend,7=evalue in the Add scored taxonomy assignments example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hits-cols"
          }
        },
        {
          "id": "text",
          "label": "Annotation table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 28,
            "prefix": "--text",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Join imported numeric or category columns to assembly identifiers.\nValue: One delimited text file with an identifier column and at least one data column.\nIf omitted: No external text fields are added.\nConditions: For the header route name the identifier column and enable --text-header. Duplicate identifiers can change the representation from scalar to array.\nExample: Use scores.tsv in the Add measurements from a headered table example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--text"
          }
        },
        {
          "id": "header",
          "label": "Read a header row",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--text-header"
          },
          "doc": "Purpose: Use the first row for column names rather than as data.\nValue: A switch with no following value.\nIf omitted: The first row is treated as data.\nConditions: For text and synonym import the header labels must describe the source columns.\nExample: Enable --text-header for the documented read a header row request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--text-header"
          }
        },
        {
          "id": "synonyms",
          "label": "Identifier aliases",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 36,
            "prefix": "--synonyms",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Attach alternate labels to existing assembly records.\nValue: One delimited table such as identifier and local alias.\nIf omitted: No alias field is added.\nConditions: Use identifiers matching the input BlobDir. The alias list does not change identifiers.json.\nExample: Use synonyms.tsv in the Add alternate record names example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--synonyms"
          }
        },
        {
          "id": "key",
          "label": "Metadata assignment",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--key",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set or extend a named metadata value.\nValue: One path=value pair, dot-delimited for nested keys.\nIf omitted: Metadata is left as supplied or generated.\nConditions: A repeated nested key can accumulate values in add mode. Replace mode uses the new value. A top-level attribute must exist in the release metadata model.\nExample: Use assembly.note=local in the Add a metadata value example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--key"
          }
        },
        {
          "id": "dataset",
          "label": "Writable BlobDir",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the dataset to edit in place.\nValue: A prepared directory with meta.json, identifiers.json and the fields required by the task.\nIf omitted: Supply the dataset for data operations.\nConditions: Use a disposable writable copy. A read-only staged Directory cannot receive the edits; verify the location the wrapper opens.\nExample: Use WritableBlobDir in the Add coverage from mapped reads example."
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the full released add usage and options.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Repeated input flags, low-level metadata/link operations, tRNAscan and advanced formats outside the displayed tasks are listed in the option inventory.",
          "Other observed native spellings outside these typed tasks: --bed, --beddir, --bedtsv, --bedtsvdir, --bitscore, --blobdb, --create, --evalue, --hit-count, --link, --meta, --pileup-args, --replace, --skip-link-test, --taxid, --taxrule, --text-cols, --text-delimiter, --text-no-array, --threads, --trnascan, --update-plot."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "fasta"
              },
              {
                "input": "busco"
              },
              {
                "input": "alignment"
              },
              {
                "input": "hits"
              },
              {
                "input": "taxdump"
              },
              {
                "input": "columns"
              },
              {
                "input": "text"
              },
              {
                "input": "header"
              },
              {
                "input": "synonyms"
              },
              {
                "input": "key"
              },
              {
                "input": "dataset"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "hits-requires-taxdump",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "taxdump"
              }
            },
            "doc": "This operation needs taxonomy directory when scored similarity hits is selected.",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "hits"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "coverage",
            "label": "Add coverage from mapped reads",
            "doc": "Supply the alignment and a writable dataset with matching identifiers, length and ncount fields. Inspect reads_cov.json and meta.json. The observed values 0.3333, 0.3333 and 0.0 are per-record mean depths.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the alignment and a writable dataset with matching identifiers, length and ncount fields. Inspect reads_cov.json and meta.json. The observed values 0.3333, 0.3333 and 0.0 are per-record mean depths.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-coverage",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/coverage/stdout.txt"
            ]
          },
          {
            "key": "busco",
            "label": "Add BUSCO outcomes",
            "doc": "Supply the completed BUSCO table and writable BlobDir. Inspect the lineage-specific _busco.json and metadata, including the header's lineage size; no BUSCO analysis is launched.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "busco"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "busco"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the completed BUSCO table and writable BlobDir. Inspect the lineage-specific _busco.json and metadata, including the header's lineage size; no BUSCO analysis is launched.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "busco"
                    },
                    "value": {
                      "class": "File",
                      "location": "full_table.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-busco",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "busco"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/busco/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/repeat-fragment.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/short-count.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/new-label.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/py-summary-zero-count/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/seq-range-compleasm/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/seq-range-busco/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/suffix-mixed/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/files/products/Rust-seq-range-compleasm/identifiers.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/files/products/Rust-seq-range-compleasm/any_odb12_busco.json"
            ]
          },
          {
            "key": "compleasm",
            "label": "Add a Compleasm full table",
            "doc": "Use the Compleasm full table with the same --busco option and a writable dataset. Read meta.json and the lineage's field JSON together. The fixture has three input rows and a header lineage size of four: Complete alpha and Fragmented beta yield C=1,F=1,M=2,n=4. After selecting beta alone the header denominator is still 4. Replacing the table with two complete outcomes changes C to 2 and preserves the denominator. A missing producer header or unmatched record ID fails here. Rust snail counted distinct marker IDs present in the file, including an explicit Missing row: in a separate five-member-header control the same input gave Rust total=4 and Python t=5. An additional unmatched record raised Rust total to 5 even though its complete count stayed 2.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "busco"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "busco"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the Compleasm full table with the same --busco option and a writable dataset. Read meta.json and the lineage's field JSON together. The fixture has three input rows and a header lineage size of four: Complete alpha and Fragmented beta yield C=1,F=1,M=2,n=4. After selecting beta alone the header denominator is still 4. Replacing the table with two complete outcomes changes C to 2 and preserves the denominator. A missing producer header or unmatched record ID fails here. Rust snail counted distinct marker IDs present in the file, including an explicit Missing row: in a separate five-member-header control the same input gave Rust total=4 and Python t=5. An additional unmatched record raised Rust total to 5 even though its complete count stayed 2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "busco"
                    },
                    "value": {
                      "class": "File",
                      "location": "compleasm.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compleasm",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "busco"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/add/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/fixtures/compleasm.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/compleasm.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/snail/compleasm.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/snail/unknown.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/py-add-unknown/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/repeat-fragment.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/short-count.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/new-label.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/py-summary-zero-count/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/files/inputs/compleasm.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/files/datasets/Plain/toy_odb10_busco.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/files/datasets/Plain/meta.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/files/summaries/Plain.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/files/summaries/selected.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/unmatched/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/no-header/stderr.txt"
            ]
          },
          {
            "key": "hits",
            "label": "Add scored taxonomy assignments",
            "doc": "Use the explicitly mapped seven-column fixture and matching cached taxdump. Read bestsumorder_phylum.json with its keys and identifiers.json. A taxonomic label summarizes the supplied hits and resource, not the identity of every base.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "hits"
              },
              {
                "input": "taxdump"
              },
              {
                "input": "columns"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "hits"
              },
              {
                "input": "taxdump"
              },
              {
                "input": "columns"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the explicitly mapped seven-column fixture and matching cached taxdump. Read bestsumorder_phylum.json with its keys and identifiers.json. A taxonomic label summarizes the supplied hits and resource, not the identity of every base.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "hits"
                    },
                    "value": {
                      "class": "File",
                      "location": "hits-full.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "taxdump"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "taxdump"
                    }
                  },
                  {
                    "ref": {
                      "input": "columns"
                    },
                    "value": "1=qseqid,2=staxids,3=bitscore,4=sseqid,5=qstart,6=qend,7=evalue"
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hits",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "hits"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "taxdump"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "columns"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "columns"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/add-taxonomy/stdout.txt"
            ]
          },
          {
            "key": "table",
            "label": "Add measurements from a headered table",
            "doc": "Give a table headed identifier and score, then inspect score.json and align values to identifiers.json. Ordinary add skips existing field IDs with a warning. Replace writes them.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "text"
              },
              {
                "input": "header"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "text"
              },
              {
                "input": "header"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a table headed identifier and score, then inspect score.json and align values to identifiers.json. Ordinary add skips existing field IDs with a warning. Replace writes them.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "text"
                    },
                    "value": {
                      "class": "File",
                      "location": "scores.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "header"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-table",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "text"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "header"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/add-text/command.json"
            ]
          },
          {
            "key": "aliases",
            "label": "Add alternate record names",
            "doc": "Give a headered table of canonical and alternate labels. Find the resulting alias field by its ID in meta.json, keeping identifiers.json as the row order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "synonyms"
              },
              {
                "input": "header"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "synonyms"
              },
              {
                "input": "header"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a headered table of canonical and alternate labels. Find the resulting alias field by its ID in meta.json, keeping identifiers.json as the row order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "synonyms"
                    },
                    "value": {
                      "class": "File",
                      "location": "synonyms.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "header"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-aliases",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "synonyms"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "header"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/synonyms/command.json"
            ]
          },
          {
            "key": "metadata",
            "label": "Add a metadata value",
            "doc": "Use the existing dataset and one dotted assignment. Inspect assembly.note in meta.json. Repeating add on this nested key can produce a list; replace can change it back to one value.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "key"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "key"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the existing dataset and one dotted assignment. Inspect assembly.note in meta.json. Repeating add on this nested key can produce a list; replace can change it back to one value.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "key"
                    },
                    "value": "assembly.note=local"
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-metadata",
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
                            "input": "key"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "key"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/add-key-again/command.json"
            ]
          },
          {
            "key": "sequences",
            "label": "Add FASTA-derived fields",
            "doc": "Use matching unique identifiers and compare them with identifiers.json before editing. On four existing rows, ordinary add with a partial FASTA kept lengths totaling 23 but changed assembly.file and assembly.span to the new file and 7. Replace kept the four original IDs, dropped the new ID, and wrote zeros for absent records, producing lengths [4,0,3,0]. Both datasets passed basic validation. Compare IDs, lengths, span and filename after the command.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use matching unique identifiers and compare them with identifiers.json before editing. On four existing rows, ordinary add with a partial FASTA kept lengths totaling 23 but changed assembly.file and assembly.span to the new file and 7. Replace kept the four original IDs, dropped the new ID, and wrote zeros for absent records, producing lengths [4,0,3,0]. Both datasets passed basic validation. Compare IDs, lengths, span and filename after the command.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sequences",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/add-subset-fasta/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/start/identifiers.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/start/length.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/after-add/length.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/after-add/meta.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/validate-add/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Print the full released add usage and options.",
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
                "doc": "Print the full released add usage and options.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
            ]
          },
          {
            "key": "changed",
            "label": "Changed BlobDir",
            "doc": "Changes appear under the writable input directory. Inspect meta.json, identifiers.json and the named field JSONs as one dataset. Stage a disposable writable copy when the original must be preserved.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-add-help/stdout.txt"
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
      "id": "#replace",
      "class": "CommandLineTool",
      "label": "BlobTools2 replace",
      "doc": "Replace fields in an existing BlobDir. Inspect the original version's add parser, which also implements create and replace. Direct edits and caches use on-disk paths. To remove fields select #remove. Replace plus --meta with FASTA or BED can delete visible files before validation.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtools",
        "replace"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Compute length, GC fraction and unresolved base counts for records indexed by the first whitespace-delimited header token.\nValue: One plain or gzip-compressed FASTA assembly.\nIf omitted: No sequence fields are computed from FASTA.\nConditions: Use unique identifiers and at least one A, T, W, C, G or S per record. Duplicate IDs reuse their first position and last sequence. A record containing only uncounted characters raises division by zero.\nExample: Use assembly.fa in the Replace FASTA-derived fields example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "busco",
          "label": "BUSCO or Compleasm full table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--busco",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Import existing completeness results as a per-record field.\nValue: A supported BUSCO or Compleasm full table with producer, version, lineage size, column names and record identifiers.\nIf omitted: No BUSCO field or lineage-specific completeness information is added.\nConditions: This command reads completed results. The header lineage count supplies the summary denominator even when a filter retains one assembly record. Compare file producer/version, Sequence IDs, category keys and the metadata count. A three-row table can have a four-member lineage. Python recognizes the exact Fragmented label, counts repeated group IDs for D and derives S=C-D. Use exact assembly identifiers. With record rA, Python accepted rA:1-4 for BUSCO 5.4.7 but rejected it for Compleasm 0.2.6. Removing a trailing underscore and digits is a whole-table fallback and can disrupt a previously exact ID. Check group IDs and producer-specific status spellings in the original table. Duplicate fragments gave S=-2, a declared total smaller than observed groups gave M=-2, and a zero denominator failed at summary time.\nExample: Use full_table.tsv in the Replace BUSCO outcomes example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--busco"
          }
        },
        {
          "id": "alignment",
          "label": "Read alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--cov",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Derive per-record coverage from matching reference alignments.\nValue: One coordinate-sorted, readable BAM. The upstream help also lists SAM and CRAM; execution evidence here is BAM.\nIf omitted: No alignment-derived coverage field is added.\nConditions: Reference names must agree with identifiers.json. A missing adjacent index may be created and removed by this path. Provide a writable staging directory or a usable index.\nExample: Use reads.bam in the Replace coverage from mapped reads example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cov"
          },
          "secondaryFiles": [
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": ".bai",
              "required": false
            }
          ]
        },
        {
          "id": "hits",
          "label": "Scored similarity hits",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--hits",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign taxonomy to assembly records from tab-separated similarity results.\nValue: One prepared tabular file with query identifier, subject taxid and ID, bitscore, query start/end and E-value as described by the column map.\nIf omitted: No taxonomic hits are loaded.\nConditions: Match input record IDs and provide the taxonomy resource. A four-column input can reach a coordinate calculation with a missing position and fail in this version.\nExample: Use hits-full.tsv in the Replace scored taxonomy assignments example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hits"
          }
        },
        {
          "id": "taxdump",
          "label": "Taxonomy directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--taxdump",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Resolve taxon numbers and their ancestral named ranks for hit or metadata import.\nValue: An NCBI new_taxdump directory with nodes.dmp, names.dmp and taxidlineage.dmp, or an existing compatible taxdump.json.\nIf omitted: Taxonomy-free tasks need no database. Taxonomy import needs a prepared resource.\nConditions: Uncached parsing writes taxdump.json beside the source files, so a fresh taxonomy must be writable. A precomputed cache is read preferentially.\nExample: Use taxdump in the Replace scored taxonomy assignments example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxdump"
          }
        },
        {
          "id": "columns",
          "label": "Hit column map",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--hits-cols",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Specify exactly how numbered columns map to fields used by the parser.\nValue: One comma-separated, one-based column=field list with no added shell quotes.\nIf omitted: Native order uses 1=qseqid,2=staxids,3=bitscore,5=sseqid,10=qstart,11=qend,14=evalue.\nConditions: A standard 12-column BLAST report has different meanings. Confirm actual source column names, bounds and taxids.\nExample: Use 1=qseqid,2=staxids,3=bitscore,4=sseqid,5=qstart,6=qend,7=evalue in the Replace scored taxonomy assignments example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hits-cols"
          }
        },
        {
          "id": "text",
          "label": "Annotation table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 28,
            "prefix": "--text",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Join imported numeric or category columns to assembly identifiers.\nValue: One delimited text file with an identifier column and at least one data column.\nIf omitted: No external text fields are added.\nConditions: For the header route name the identifier column and enable --text-header. Duplicate identifiers can change the representation from scalar to array.\nExample: Use scores.tsv in the Replace measurements from a headered table example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--text"
          }
        },
        {
          "id": "header",
          "label": "Read a header row",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--text-header"
          },
          "doc": "Purpose: Use the first row for column names rather than as data.\nValue: A switch with no following value.\nIf omitted: The first row is treated as data.\nConditions: For text and synonym import the header labels must describe the source columns.\nExample: Enable --text-header for the documented read a header row request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--text-header"
          }
        },
        {
          "id": "synonyms",
          "label": "Identifier aliases",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 36,
            "prefix": "--synonyms",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Attach alternate labels to existing assembly records.\nValue: One delimited table such as identifier and local alias.\nIf omitted: No alias field is added.\nConditions: Use identifiers matching the input BlobDir. The alias list does not change identifiers.json.\nExample: Use synonyms.tsv in the Replace alternate record names example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--synonyms"
          }
        },
        {
          "id": "key",
          "label": "Metadata assignment",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--key",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set or extend a named metadata value.\nValue: One path=value pair, dot-delimited for nested keys.\nIf omitted: Metadata is left as supplied or generated.\nConditions: A repeated nested key can accumulate values in add mode. Replace mode uses the new value. A top-level attribute must exist in the release metadata model.\nExample: Use assembly.note=local in the Replace a metadata value example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--key"
          }
        },
        {
          "id": "dataset",
          "label": "Writable BlobDir",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the dataset to edit in place.\nValue: A prepared directory with meta.json, identifiers.json and the fields required by the task.\nIf omitted: Supply the dataset for data operations.\nConditions: Use a disposable writable copy. A read-only staged Directory cannot receive the edits; verify the location the wrapper opens.\nExample: Use WritableBlobDir in the Replace coverage from mapped reads example."
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the full released replace usage and options.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Repeated input flags, low-level metadata/link operations, tRNAscan and advanced formats outside the displayed tasks are listed in the option inventory.",
          "Other observed native spellings outside these typed tasks: --bed, --beddir, --bedtsv, --bedtsvdir, --bitscore, --blobdb, --create, --evalue, --hit-count, --link, --meta, --pileup-args, --replace, --skip-link-test, --taxid, --taxrule, --text-cols, --text-delimiter, --text-no-array, --threads, --trnascan, --update-plot."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "fasta"
              },
              {
                "input": "busco"
              },
              {
                "input": "alignment"
              },
              {
                "input": "hits"
              },
              {
                "input": "taxdump"
              },
              {
                "input": "columns"
              },
              {
                "input": "text"
              },
              {
                "input": "header"
              },
              {
                "input": "synonyms"
              },
              {
                "input": "key"
              },
              {
                "input": "dataset"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "hits-requires-taxdump",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "taxdump"
              }
            },
            "doc": "This operation needs taxonomy directory when scored similarity hits is selected.",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "hits"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "coverage",
            "label": "Replace coverage from mapped reads",
            "doc": "Supply the alignment and a writable dataset with matching identifiers, length and ncount fields. Inspect reads_cov.json and meta.json. The observed values 0.3333, 0.3333 and 0.0 are per-record mean depths.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the alignment and a writable dataset with matching identifiers, length and ncount fields. Inspect reads_cov.json and meta.json. The observed values 0.3333, 0.3333 and 0.0 are per-record mean depths.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-coverage",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/coverage/stdout.txt"
            ]
          },
          {
            "key": "busco",
            "label": "Replace BUSCO outcomes",
            "doc": "Supply the completed BUSCO table and writable BlobDir. Inspect the lineage-specific _busco.json and metadata, including the header's lineage size; no BUSCO analysis is launched.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "busco"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "busco"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the completed BUSCO table and writable BlobDir. Inspect the lineage-specific _busco.json and metadata, including the header's lineage size; no BUSCO analysis is launched.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "busco"
                    },
                    "value": {
                      "class": "File",
                      "location": "full_table.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-busco",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "busco"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/busco/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/repeat-fragment.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/short-count.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/new-label.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/py-summary-zero-count/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/seq-range-compleasm/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/seq-range-busco/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/suffix-mixed/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/files/products/Rust-seq-range-compleasm/identifiers.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/files/products/Rust-seq-range-compleasm/any_odb12_busco.json"
            ]
          },
          {
            "key": "compleasm",
            "label": "Replace a Compleasm full table",
            "doc": "Use the Compleasm full table with the same --busco option and a writable dataset. Read meta.json and the lineage's field JSON together. The fixture has three input rows and a header lineage size of four: Complete alpha and Fragmented beta yield C=1,F=1,M=2,n=4. After selecting beta alone the header denominator is still 4. Replacing the table with two complete outcomes changes C to 2 and preserves the denominator. A missing producer header or unmatched record ID fails here. Rust snail counted distinct marker IDs present in the file, including an explicit Missing row: in a separate five-member-header control the same input gave Rust total=4 and Python t=5. An additional unmatched record raised Rust total to 5 even though its complete count stayed 2.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "busco"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "busco"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the Compleasm full table with the same --busco option and a writable dataset. Read meta.json and the lineage's field JSON together. The fixture has three input rows and a header lineage size of four: Complete alpha and Fragmented beta yield C=1,F=1,M=2,n=4. After selecting beta alone the header denominator is still 4. Replacing the table with two complete outcomes changes C to 2 and preserves the denominator. A missing producer header or unmatched record ID fails here. Rust snail counted distinct marker IDs present in the file, including an explicit Missing row: in a separate five-member-header control the same input gave Rust total=4 and Python t=5. An additional unmatched record raised Rust total to 5 even though its complete count stayed 2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "busco"
                    },
                    "value": {
                      "class": "File",
                      "location": "compleasm-alt.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "CompleasmBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compleasm",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "busco"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/replace/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/fixtures/compleasm.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/compleasm.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/snail/compleasm.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/snail/unknown.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/py-add-unknown/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/repeat-fragment.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/short-count.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/new-label.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/py-summary-zero-count/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/files/inputs/compleasm-alt.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/files/datasets/Replace/toy_odb10_busco.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/files/datasets/Replace/meta.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/files/summaries/Replace.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/files/summaries/selected.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/unmatched/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/compleasm-01/no-header/stderr.txt"
            ]
          },
          {
            "key": "hits",
            "label": "Replace scored taxonomy assignments",
            "doc": "Use the explicitly mapped seven-column fixture and matching cached taxdump. Read bestsumorder_phylum.json with its keys and identifiers.json. A taxonomic label summarizes the supplied hits and resource, not the identity of every base.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "hits"
              },
              {
                "input": "taxdump"
              },
              {
                "input": "columns"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "hits"
              },
              {
                "input": "taxdump"
              },
              {
                "input": "columns"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the explicitly mapped seven-column fixture and matching cached taxdump. Read bestsumorder_phylum.json with its keys and identifiers.json. A taxonomic label summarizes the supplied hits and resource, not the identity of every base.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "hits"
                    },
                    "value": {
                      "class": "File",
                      "location": "hits-full.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "taxdump"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "taxdump"
                    }
                  },
                  {
                    "ref": {
                      "input": "columns"
                    },
                    "value": "1=qseqid,2=staxids,3=bitscore,4=sseqid,5=qstart,6=qend,7=evalue"
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hits",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "hits"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "taxdump"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "columns"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "columns"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/add-taxonomy/stdout.txt"
            ]
          },
          {
            "key": "table",
            "label": "Replace measurements from a headered table",
            "doc": "Give a table headed identifier and score, then inspect score.json and align values to identifiers.json. Ordinary add skips existing field IDs with a warning. Replace writes them.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "text"
              },
              {
                "input": "header"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "text"
              },
              {
                "input": "header"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a table headed identifier and score, then inspect score.json and align values to identifiers.json. Ordinary add skips existing field IDs with a warning. Replace writes them.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "text"
                    },
                    "value": {
                      "class": "File",
                      "location": "scores.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "header"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-table",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "text"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "header"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/add-text/command.json"
            ]
          },
          {
            "key": "aliases",
            "label": "Replace alternate record names",
            "doc": "Give a headered table of canonical and alternate labels. Find the resulting alias field by its ID in meta.json, keeping identifiers.json as the row order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "synonyms"
              },
              {
                "input": "header"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "synonyms"
              },
              {
                "input": "header"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a headered table of canonical and alternate labels. Find the resulting alias field by its ID in meta.json, keeping identifiers.json as the row order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "synonyms"
                    },
                    "value": {
                      "class": "File",
                      "location": "synonyms.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "header"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-aliases",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "synonyms"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "header"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/synonyms/command.json"
            ]
          },
          {
            "key": "metadata",
            "label": "Replace a metadata value",
            "doc": "Use the existing dataset and one dotted assignment. Inspect assembly.note in meta.json. Repeating add on this nested key can produce a list; replace can change it back to one value.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "key"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "key"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the existing dataset and one dotted assignment. Inspect assembly.note in meta.json. Repeating add on this nested key can produce a list; replace can change it back to one value.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "key"
                    },
                    "value": "assembly.note=local"
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-metadata",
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
                            "input": "key"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "key"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/replace-key/command.json"
            ]
          },
          {
            "key": "sequences",
            "label": "Replace FASTA-derived fields",
            "doc": "Use matching unique identifiers and compare them with identifiers.json before editing. On four existing rows, ordinary add with a partial FASTA kept lengths totaling 23 but changed assembly.file and assembly.span to the new file and 7. Replace kept the four original IDs, dropped the new ID, and wrote zeros for absent records, producing lengths [4,0,3,0]. Both datasets passed basic validation. Compare IDs, lengths, span and filename after the command.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use matching unique identifiers and compare them with identifiers.json before editing. On four existing rows, ordinary add with a partial FASTA kept lengths totaling 23 but changed assembly.file and assembly.span to the new file and 7. Replace kept the four original IDs, dropped the new ID, and wrote zeros for absent records, producing lengths [4,0,3,0]. Both datasets passed basic validation. Compare IDs, lengths, span and filename after the command.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sequences",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/replace-subset-fasta/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/start/identifiers.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/start/length.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/after-replace/length.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/after-replace/meta.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/validate-replace/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Print the full released replace usage and options.",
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
                "doc": "Print the full released replace usage and options.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxdump"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "columns"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "synonyms"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "key"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
            ]
          },
          {
            "key": "changed",
            "label": "Changed BlobDir",
            "doc": "Changes appear under the writable input directory. Inspect meta.json, identifiers.json and the named field JSONs as one dataset. Stage a disposable writable copy when the original must be preserved.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-replace-help/stdout.txt"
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
      "id": "#filter",
      "class": "CommandLineTool",
      "label": "BlobTools2 filter",
      "doc": "Inspect or export a selected subset. --list is accepted but ignored in this release. The tested exact-ID file uses --json. A successful exit can also leave a requested table absent if its parent does not exist.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtools",
        "filter"
      ],
      "inputs": [
        {
          "id": "param",
          "label": "Field filter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--param",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Apply a condition to a named dataset field.\nValue: One field--Min=value or field--Max=value for a numeric field. Bounds include the endpoint.\nIf omitted: No numeric filter is applied.\nConditions: The native parser warns and skips an unknown field or predicate and can still export all rows. Verify identifiers in the result.\nExample: Use length--Min=12 in the Export rows passing a length threshold example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--param"
          }
        },
        {
          "id": "query",
          "label": "Viewer query string",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--query-string",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Apply URL-decoded, ampersand-separated field conditions locally.\nValue: One local condition such as length--Max=12. The native CLI also accepts ampersand-separated conditions. The Core draft-5 word binding rejects a literal ampersand.\nIf omitted: Only explicit field or JSON selection is used.\nConditions: Both Min and Max include the specified numeric value.\nExample: Use length--Max=12 in the Reuse a length condition from a Viewer query example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--query-string"
          }
        },
        {
          "id": "selection",
          "label": "Viewer selection JSON",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--json",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict results to the identifier set in a Viewer selection file.\nValue: A JSON object with an identifiers array of exact assembly IDs.\nIf omitted: The JSON selection places no restriction on the output.\nConditions: Matches follow dataset order. Unknown names and repeated requested IDs produce no additional rows. Check identifiers in the exported table.\nExample: Use selection.json in the Export an exact list of record IDs example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--json"
          }
        },
        {
          "id": "list",
          "label": "Advertised text ID list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Expose the native text-list spelling for a diagnostic comparison. In 4.5.5-r1 this value is accepted and ignored.\nValue: One plain text file containing selected IDs.\nIf omitted: This release makes no restriction from this option in either case.\nConditions: Never rely on this switch for exclusion. The native test with a one-ID list and with an absent filename exported all three records.\nExample: Use selection.txt in the Check this release's ignored text-list option example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--list"
          }
        },
        {
          "id": "table",
          "label": "Export table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--table",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected rows and field columns.\nValue: A writable .tsv or .csv path, or the native uppercase token STDOUT for a JSON representation on standard output.\nIf omitted: No data table is exported.\nConditions: Output begins with source row index and identifier. A missing output parent can yield exit 0 without a file.\nExample: Use rows.tsv in the Export rows passing a length threshold example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--table"
          }
        },
        {
          "id": "fields",
          "label": "Exported field IDs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--table-fields",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select and order the additional table columns.\nValue: Comma-separated field IDs that exist in meta.json, or plot for current plot axes.\nIf omitted: The native default plot exports the available plot axes after index and identifiers.\nConditions: Confirm actual columns in the first output row. Index refers to this input dataset's zero-based row. It changes if a subset is saved and reopened. Use the identifier to join separate datasets.\nExample: Use length,gc,ncount in the Export rows passing a length threshold example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--table-fields"
          }
        },
        {
          "id": "summary",
          "label": "QC summary JSON",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 28,
            "prefix": "--summary",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Summarize the retained records and the fields available in this dataset.\nValue: One JSON output filename.\nIf omitted: No JSON summary is written.\nConditions: Read summaryStats with identifiers and length/gc/ncount fields. Its GC is the length-weighted mean of per-record GC fractions; at=1-gc. N is independently divided by span and the three fractions can sum to more than one. With no matching rows, a table alone contains its header; requesting a summary too can leave that table written before a division-by-zero error.\nExample: Use summary.json in the Summarize the dataset or a selected subset example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--summary"
          }
        },
        {
          "id": "outdir",
          "label": "Filtered BlobDir",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 32,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Generate a dataset containing the retained records.\nValue: A fresh relative directory name; the *_BlobDir suffix is not required by the program.\nIf omitted: No subset directory is generated.\nConditions: With zero retained records the writer can create identifiers.json then fail on the minimum of an empty field. Check meta.json and field arrays before use.\nExample: Use FilteredBlobDir in the Write a filtered BlobDir example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          }
        },
        {
          "id": "invert",
          "label": "Invert the selection",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--invert"
          },
          "doc": "Purpose: Complement the applicable selection at the relevant filter stage.\nValue: A switch with no following value.\nIf omitted: Keep the ordinary matching numeric or JSON selection.\nConditions: Multiple filtering steps can apply inversion separately. For an unambiguous complement, use one selector.\nExample: Enable --invert for the documented invert the selection request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--invert"
          }
        },
        {
          "id": "fasta",
          "label": "Original assembly to export",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 40,
            "prefix": "--fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Write the selected sequence records from the supplied source FASTA.\nValue: The FASTA whose identifiers match this dataset.\nIf omitted: No filtered FASTA is written.\nConditions: The result is written alongside the input; its parent must be writable. Check selected headers.\nExample: Use assembly.fa in the Export selected source sequences example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "text",
          "label": "Source text table to export",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 44,
            "prefix": "--text",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Filter the rows in an external delimited table by the retained IDs.\nValue: A text table, optionally with a first header row.\nIf omitted: No separate text file is exported.\nConditions: Match the source identifier column and delimiters; output is beside this input.\nExample: Use scores.tsv in the Export matching rows of an external table example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--text"
          }
        },
        {
          "id": "header",
          "label": "Read a header row",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--text-header"
          },
          "doc": "Purpose: Use the first row for column names rather than as data.\nValue: A switch with no following value.\nIf omitted: The first row is treated as data.\nConditions: For text and synonym import the header labels must describe the source columns.\nExample: Enable --text-header for the documented read a header row request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--text-header"
          }
        },
        {
          "id": "fastq",
          "label": "Source reads",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 52,
            "prefix": "--fastq",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Write read records associated with retained reference sequences using their alignments.\nValue: One FASTQ file for the single-input form.\nIf omitted: No filtered FASTQ is written.\nConditions: Give a matching BAM as --cov, with read names matching the FASTQ. The advertised repeated option also supports paired inputs outside this single-slot form.\nExample: Use reads.fq in the Export reads mapped to selected assembly records example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fastq"
          }
        },
        {
          "id": "alignment",
          "label": "Read-to-assembly alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 56,
            "prefix": "--cov",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Associate FASTQ records with selected reference IDs.\nValue: A sorted BAM with matching target and query names for this task.\nIf omitted: The FASTQ export is unusable without an alignment.\nConditions: The BAM index may be created beside the BAM if absent. Inspect selected names and the FASTQ output.\nExample: Use reads.bam in the Export reads mapped to selected assembly records example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cov"
          },
          "secondaryFiles": [
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": ".bai",
              "required": false
            }
          ]
        },
        {
          "id": "suffix",
          "label": "Filtered filename suffix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--suffix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Insert the suffix in the source filename for FASTA, FASTQ or generic text export.\nValue: One filename component such as selected.\nIf omitted: The native suffix is filtered.\nConditions: Preserve the input's writable parent. Example assembly.fa yields assembly.selected.fa.\nExample: Use selected in the Export selected source sequences example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--suffix"
          }
        },
        {
          "id": "dataset",
          "label": "Input BlobDir",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the aligned field arrays and metadata from this dataset.\nValue: A prepared directory with meta.json, identifiers.json and the fields required by the task.\nIf omitted: Supply the dataset for data operations.\nConditions: Keep metadata and every referenced field together. Select the dataset rather than a single array JSON.\nExample: Use BlobDir in the Export rows passing a length threshold example."
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the full released filter usage and options.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_reports",
          "label": "Exported tables and summaries",
          "doc": "Read the named .tsv/.csv table or .json summary in the job directory. The index is zero-based within the BlobDir read by this command. A filtered BlobDir assigns new indices. Join across exports by identifier. Other locations require explicit retrieval.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.csv",
              "*.json"
            ]
          }
        },
        {
          "id": "out_subset",
          "label": "Filtered BlobDir",
          "doc": "Inspect the new meta.json and the aligned field arrays. Empty output selections can leave a partial directory before an error.",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "outputBinding": {
            "glob": [
              "*BlobDir"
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The typed slot takes one --param or one primary --fastq. Repeated filters, paired reads, custom rank and text delimiters remain native advanced forms.",
          "Other observed native spellings outside these typed tasks: --summary-rank, --taxdump, --taxrule, --text-delimiter, --text-id-column."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "param"
              },
              {
                "input": "query"
              },
              {
                "input": "selection"
              },
              {
                "input": "list"
              },
              {
                "input": "table"
              },
              {
                "input": "fields"
              },
              {
                "input": "summary"
              },
              {
                "input": "outdir"
              },
              {
                "input": "invert"
              },
              {
                "input": "fasta"
              },
              {
                "input": "text"
              },
              {
                "input": "header"
              },
              {
                "input": "fastq"
              },
              {
                "input": "alignment"
              },
              {
                "input": "suffix"
              },
              {
                "input": "dataset"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "fastq-requires-alignment",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "alignment"
              }
            },
            "doc": "This operation needs read-to-assembly alignment when source reads is selected.",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "fastq"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "table",
            "label": "Export rows passing a length threshold",
            "doc": "Supply the dataset, a numeric filter and a TSV path. Inspect index and identifiers before counting rows. A length exactly equal to the minimum is retained.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "param"
              },
              {
                "input": "table"
              },
              {
                "input": "fields"
              },
              {
                "input": "invert"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "param"
              },
              {
                "input": "table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the dataset, a numeric filter and a TSV path. Inspect index and identifiers before counting rows. A length exactly equal to the minimum is retained.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "param"
                    },
                    "value": "length--Min=12"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "rows.tsv"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply the dataset, a numeric filter and a TSV path. Inspect index and identifiers before counting rows. A length exactly equal to the minimum is retained.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "param"
                    },
                    "value": "length--Min=12"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "rows.tsv"
                  },
                  {
                    "ref": {
                      "input": "fields"
                    },
                    "value": "length,gc,ncount"
                  },
                  {
                    "ref": {
                      "input": "invert"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-table",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "param"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "param"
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
                            "input": "table"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "table"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "query"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "selection"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "summary"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "suffix"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/filter-equality/command.json"
            ]
          },
          {
            "key": "json",
            "label": "Export an exact list of record IDs",
            "doc": "Supply a Viewer selection JSON, the BlobDir and a table output. Check that only beta appears in the example and that its original index is 1.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "selection"
              },
              {
                "input": "table"
              },
              {
                "input": "fields"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "selection"
              },
              {
                "input": "table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a Viewer selection JSON, the BlobDir and a table output. Check that only beta appears in the example and that its original index is 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": {
                      "class": "File",
                      "location": "selection.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "selected.tsv"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply a Viewer selection JSON, the BlobDir and a table output. Check that only beta appears in the example and that its original index is 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": {
                      "class": "File",
                      "location": "selection.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "selected.tsv"
                  },
                  {
                    "ref": {
                      "input": "fields"
                    },
                    "value": "length,gc,ncount"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-json",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "selection"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "table"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "table"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "query"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "summary"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "invert"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "suffix"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/filter-from-json/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/products/subset.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/products/remapped.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/subset/identifiers.json"
            ]
          },
          {
            "key": "list-check",
            "label": "Check this release's ignored text-list option",
            "doc": "Reproduce the accepted but ineffective --list spelling using a one-line beta list. Inspect all three IDs in the emitted table. Use the JSON selection task for an actual ID subset.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "list"
              },
              {
                "input": "table"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "list"
              },
              {
                "input": "table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Reproduce the accepted but ineffective --list spelling using a one-line beta list. Inspect all three IDs in the emitted table. Use the JSON selection task for an actual ID subset.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "list"
                    },
                    "value": {
                      "class": "File",
                      "location": "selection.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "list-control.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list-check",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "list"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "table"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "table"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "query"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "selection"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fields"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "summary"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "invert"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "suffix"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/filter-from-list/command.json"
            ]
          },
          {
            "key": "url",
            "label": "Reuse a length condition from a Viewer query",
            "doc": "Use the dataset, the single maximum-length condition and a TSV path. The 12- and 8-base records pass, including the boundary at 12. Compound native query strings containing an ampersand are rejected by the Core word binding before dispatch.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "query"
              },
              {
                "input": "table"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "query"
              },
              {
                "input": "table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the dataset, the single maximum-length condition and a TSV path. The 12- and 8-base records pass, including the boundary at 12. Compound native query strings containing an ampersand are rejected by the Core word binding before dispatch.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": "length--Max=12"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "short.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-url",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "query"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "query"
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
                            "input": "table"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "table"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "selection"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fields"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "summary"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "invert"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "suffix"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/filter-query/command.json"
            ]
          },
          {
            "key": "summary",
            "label": "Summarize the dataset or a selected subset",
            "doc": "Give the BlobDir and a JSON output. Inspect summaryStats, the source field files and the actual filter. Available taxonomy, BUSCO, and read-mapping sections depend on the loaded fields. The Python BUSCO/Compleasm percentage uses the lineage size from the header even on a subset. Check the source statuses, repeated group IDs and counts if S or M is negative, a percentage exceeds 100, or the reported count is zero.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "summary"
              },
              {
                "input": "param"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "summary"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the BlobDir and a JSON output. Inspect summaryStats, the source field files and the actual filter. Available taxonomy, BUSCO, and read-mapping sections depend on the loaded fields. The Python BUSCO/Compleasm percentage uses the lineage size from the header even on a subset. Check the source statuses, repeated group IDs and counts if S or M is negative, a percentage exceeds 100, or the reported count is zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "summary.json"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Give the BlobDir and a JSON output. Inspect summaryStats, the source field files and the actual filter. Available taxonomy, BUSCO, and read-mapping sections depend on the loaded fields. The Python BUSCO/Compleasm percentage uses the lineage size from the header even on a subset. Check the source statuses, repeated group IDs and counts if S or M is negative, a percentage exceeds 100, or the reported count is zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "summary.json"
                  },
                  {
                    "ref": {
                      "input": "param"
                    },
                    "value": "length--Min=12"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-summary",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "summary"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "summary"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "query"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "selection"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fields"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "invert"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "suffix"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/gc-summary/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/fixtures/compleasm.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/compleasm.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/snail/compleasm.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/snail/unknown.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/py-add-unknown/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/repeat-fragment.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/short-count.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/new-label.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/py-summary-zero-count/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/products/empty-before-summary.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/empty-both/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/files/snapshots/gc-denominator/gc.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/files/snapshots/gc-denominator/length.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/files/outputs/gc-summary.json"
            ]
          },
          {
            "key": "copy",
            "label": "Write a filtered BlobDir",
            "doc": "Give the source BlobDir, a filter and a fresh destination. Inspect new identifiers.json, meta.json, field lengths and span. Retained rows are renumbered in the new dataset. A no-match export can leave a partial directory before min() fails.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "param"
              },
              {
                "input": "outdir"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "param"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the source BlobDir, a filter and a fresh destination. Inspect new identifiers.json, meta.json, field lengths and span. Retained rows are renumbered in the new dataset. A no-match export can leave a partial directory before min() fails.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "param"
                    },
                    "value": "length--Min=12"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "FilteredBlobDir"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-copy",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "param"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "param"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "query"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "selection"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fields"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "summary"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "invert"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "suffix"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "subset"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/filter-export/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/products/remapped.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/subset/identifiers.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/empty-directory/stderr.txt"
            ]
          },
          {
            "key": "assembly",
            "label": "Export selected source sequences",
            "doc": "Supply the dataset, exact-ID JSON and the original FASTA. Inspect the headers and bases in the suffixed file beside the input. A staged path may need a writable mounted copy.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "selection"
              },
              {
                "input": "fasta"
              },
              {
                "input": "suffix"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "selection"
              },
              {
                "input": "fasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the dataset, exact-ID JSON and the original FASTA. Inspect the headers and bases in the suffixed file beside the input. A staged path may need a writable mounted copy.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": {
                      "class": "File",
                      "location": "selection.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply the dataset, exact-ID JSON and the original FASTA. Inspect the headers and bases in the suffixed file beside the input. A staged path may need a writable mounted copy.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": {
                      "class": "File",
                      "location": "selection.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "suffix"
                    },
                    "value": "selected"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assembly",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "selection"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "query"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fields"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "summary"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "invert"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "beside"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/filter-fasta/command.json"
            ]
          },
          {
            "key": "reads",
            "label": "Export reads mapped to selected assembly records",
            "doc": "Supply a selected target set, matching source BAM, FASTQ and BlobDir. Check output FASTQ names and records beside the source. A target count and an exported read count measure different things.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "selection"
              },
              {
                "input": "alignment"
              },
              {
                "input": "fastq"
              },
              {
                "input": "suffix"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "selection"
              },
              {
                "input": "alignment"
              },
              {
                "input": "fastq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a selected target set, matching source BAM, FASTQ and BlobDir. Check output FASTQ names and records beside the source. A target count and an exported read count measure different things.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": {
                      "class": "File",
                      "location": "selection-alpha.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "fastq"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply a selected target set, matching source BAM, FASTQ and BlobDir. Check output FASTQ names and records beside the source. A target count and an exported read count measure different things.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": {
                      "class": "File",
                      "location": "selection-alpha.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "fastq"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "suffix"
                    },
                    "value": "selected"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reads",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "selection"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fastq"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "query"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fields"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "summary"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "invert"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "beside"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/read-export/stdout.txt"
            ]
          },
          {
            "key": "text",
            "label": "Export matching rows of an external table",
            "doc": "Supply the BlobDir, ID JSON and a headered annotation table with the ID in its first column. Inspect retained header and lines in the suffixed text output.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "selection"
              },
              {
                "input": "text"
              },
              {
                "input": "header"
              },
              {
                "input": "suffix"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "selection"
              },
              {
                "input": "text"
              },
              {
                "input": "header"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the BlobDir, ID JSON and a headered annotation table with the ID in its first column. Inspect retained header and lines in the suffixed text output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": {
                      "class": "File",
                      "location": "selection.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "text"
                    },
                    "value": {
                      "class": "File",
                      "location": "scores.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "header"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply the BlobDir, ID JSON and a headered annotation table with the ID in its first column. Inspect retained header and lines in the suffixed text output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": {
                      "class": "File",
                      "location": "selection.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "text"
                    },
                    "value": {
                      "class": "File",
                      "location": "scores.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "header"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "suffix"
                    },
                    "value": "selected"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-text",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "selection"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "text"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "header"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "query"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fields"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "summary"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "invert"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "beside"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/filter-text/command.json"
            ]
          },
          {
            "key": "stdout",
            "label": "Read the selected table on standard output",
            "doc": "Choose the literal table target STDOUT. The native result is a JSON array of rows, including the header; select a .tsv name to produce tab-delimited text instead.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "selection"
              },
              {
                "input": "table"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "selection"
              },
              {
                "input": "table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the literal table target STDOUT. The native result is a JSON array of rows, including the header; select a .tsv name to produce tab-delimited text instead.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": {
                      "class": "File",
                      "location": "selection.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "STDOUT"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "selection"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "table"
                      },
                      "value": "STDOUT"
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "query"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fields"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "summary"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "invert"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "suffix"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/filter-stdout/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Print the full released filter usage and options.",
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
                "doc": "Print the full released filter usage and options.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "query"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "selection"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fields"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "summary"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "invert"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "text"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "header"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "suffix"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
            ]
          },
          {
            "key": "reports",
            "label": "Exported tables and summaries",
            "doc": "Read the named .tsv/.csv table or .json summary in the job directory. The index is zero-based within the BlobDir read by this command. A filtered BlobDir assigns new indices. Join across exports by identifier. Other locations require explicit retrieval.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
            ]
          },
          {
            "key": "subset",
            "label": "Filtered BlobDir",
            "doc": "Inspect the new meta.json and the aligned field arrays. Empty output selections can leave a partial directory before an error.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "outdir"
              }
            }
          },
          {
            "key": "beside",
            "label": "Files beside original input",
            "doc": "The original FASTA, FASTQ or text basename gains the suffix before its extension. Inspect the input file's actual directory. An isolated CWL staging path can be read-only or temporary.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-filter-help/stdout.txt"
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
      "id": "#remove",
      "class": "CommandLineTool",
      "label": "BlobTools2 remove",
      "doc": "Remove named fields or a whole family in place. The release can also remove matching images, CHECKSUM and summary.json. A fresh FASTA-only BlobDir without a reads attribute can fail before file writes.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtools",
        "remove"
      ],
      "inputs": [
        {
          "id": "field",
          "label": "Field ID to remove",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--field",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Remove the named field and its descendants from this copy of the dataset.\nValue: One field ID present in meta.json such as ncount.\nIf omitted: No individual field is selected by name.\nConditions: Use a writable copy with reads metadata initialized. This release can raise an AttributeError on a basic dataset lacking reads, even when the target field is present.\nExample: Use ncount in the Remove one named field example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--field"
          }
        },
        {
          "id": "all",
          "label": "Clear all non-identifier fields",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--all"
          },
          "doc": "Purpose: Remove the existing fields except identifiers.\nValue: A switch with no following value.\nIf omitted: Only individually selected fields or groups are removed.\nConditions: This rewrites metadata and removes field files, cached summary, checksum and some images. Preserve the source elsewhere.\nExample: Enable --all for the documented clear all non-identifier fields request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--all"
          }
        },
        {
          "id": "busco",
          "label": "Remove BUSCO fields",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--busco"
          },
          "doc": "Purpose: Remove the BUSCO field family and update associated metadata.\nValue: A switch with no following value.\nIf omitted: The family is retained unless matched by another selector.\nConditions: Use a disposable writable copy and inspect the remaining fields.\nExample: Enable --busco for the documented remove busco fields request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--busco"
          }
        },
        {
          "id": "cov",
          "label": "Remove coverage fields",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--cov"
          },
          "doc": "Purpose: Remove the coverage field family and update associated metadata.\nValue: A switch with no following value.\nIf omitted: The family is retained unless matched by another selector.\nConditions: Use a disposable writable copy and inspect the remaining fields.\nExample: Enable --cov for the documented remove coverage fields request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cov"
          }
        },
        {
          "id": "fasta",
          "label": "Remove FASTA-derived fields",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--fasta"
          },
          "doc": "Purpose: Remove the FASTA-derived field family and update associated metadata.\nValue: A switch with no following value.\nIf omitted: The family is retained unless matched by another selector.\nConditions: Use a disposable writable copy and inspect the remaining fields.\nExample: Enable --fasta for the documented remove fasta-derived fields request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta"
          }
        },
        {
          "id": "hits",
          "label": "Remove taxonomy fields",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--hits"
          },
          "doc": "Purpose: Remove the taxonomy field family and update associated metadata.\nValue: A switch with no following value.\nIf omitted: The family is retained unless matched by another selector.\nConditions: Use a disposable writable copy and inspect the remaining fields.\nExample: Enable --hits for the documented remove taxonomy fields request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hits"
          }
        },
        {
          "id": "dataset",
          "label": "Writable BlobDir",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the dataset to edit in place.\nValue: A prepared directory with meta.json, identifiers.json and the fields required by the task.\nIf omitted: Supply the dataset for data operations.\nConditions: Use a disposable writable copy. A read-only staged Directory cannot receive the edits; verify the location the wrapper opens.\nExample: Use WritableBlobDir in the Remove one named field example."
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the full released remove usage and options.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "A single named field can be bound. Native repeated --field accepts more than one."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "field"
              },
              {
                "input": "all"
              },
              {
                "input": "busco"
              },
              {
                "input": "cov"
              },
              {
                "input": "fasta"
              },
              {
                "input": "hits"
              },
              {
                "input": "dataset"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "field",
            "label": "Remove one named field",
            "doc": "Select one field in a writable BlobDir with prepared reads metadata. Inspect remaining keys in meta.json, actual JSON files, and removed summary or checksums.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "field"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "field"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select one field in a writable BlobDir with prepared reads metadata. Inspect remaining keys in meta.json, actual JSON files, and removed summary or checksums.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "field"
                    },
                    "value": "ncount"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-field",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "field"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "field"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "all"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cov"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/remove-explicit/command.json"
            ]
          },
          {
            "key": "all",
            "label": "Clear all fields except identifiers",
            "doc": "Select the reset switch and a writable copy. Inspect the retained identifier array and the revised metadata. Other on-disk files may remain; directory-wide deletion is not requested.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "all"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "all"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the reset switch and a writable copy. Inspect the retained identifier array and the revised metadata. Other on-disk files may remain; directory-wide deletion is not requested.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "all"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-all",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "all"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "field"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cov"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/remove-all/command.json"
            ]
          },
          {
            "key": "busco",
            "label": "Remove the BUSCO field family",
            "doc": "Use a writable, backed-up dataset that contains this family. Inspect meta.json, the removed field JSON and cached products; check the native diagnostic if reads metadata is absent.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "busco"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "busco"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a writable, backed-up dataset that contains this family. Inspect meta.json, the removed field JSON and cached products; check the native diagnostic if reads metadata is absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "busco"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-busco",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "busco"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "field"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "all"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cov"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/remove-explicit/command.json"
            ]
          },
          {
            "key": "cov",
            "label": "Remove the coverage field family",
            "doc": "Use a writable, backed-up dataset that contains this family. Inspect meta.json, the removed field JSON and cached products; check the native diagnostic if reads metadata is absent.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "cov"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "cov"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a writable, backed-up dataset that contains this family. Inspect meta.json, the removed field JSON and cached products; check the native diagnostic if reads metadata is absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "cov"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cov",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cov"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "field"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "all"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/remove-explicit/command.json"
            ]
          },
          {
            "key": "fasta",
            "label": "Remove the FASTA-derived field family",
            "doc": "Use a writable, backed-up dataset that contains this family. Inspect meta.json, the removed field JSON and cached products; check the native diagnostic if reads metadata is absent.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "fasta"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "fasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a writable, backed-up dataset that contains this family. Inspect meta.json, the removed field JSON and cached products; check the native diagnostic if reads metadata is absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fasta",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "fasta"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "field"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "all"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cov"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/remove-explicit/command.json"
            ]
          },
          {
            "key": "hits",
            "label": "Remove the taxonomy field family",
            "doc": "Use a writable, backed-up dataset that contains this family. Inspect meta.json, the removed field JSON and cached products; check the native diagnostic if reads metadata is absent.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "hits"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "hits"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a writable, backed-up dataset that contains this family. Inspect meta.json, the removed field JSON and cached products; check the native diagnostic if reads metadata is absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "WritableBlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "hits"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hits",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "hits"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "field"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "all"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cov"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changed"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/remove-explicit/command.json"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Print the full released remove usage and options.",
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
                "doc": "Print the full released remove usage and options.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "field"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "all"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cov"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hits"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt"
            ]
          },
          {
            "key": "changed",
            "label": "Changed BlobDir",
            "doc": "Changes appear under the writable input directory. Inspect meta.json, identifiers.json and the named field JSONs as one dataset. Stage a disposable writable copy when the original must be preserved.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-remove-help/stdout.txt"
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
      "id": "#validate",
      "class": "CommandLineTool",
      "label": "BlobTools2 validate",
      "doc": "Validate metadata and associated field JSONs. VALID records a schema result. For assembly QC, compare identifiers, row alignment, span and underlying sequence content separately. A dataset produced by the Rust creator can fail this Python schema at fields[0].type. An explicit file path relies on adjacent data files.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtools",
        "validate"
      ],
      "inputs": [
        {
          "id": "basic",
          "label": "Check basic metadata",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--basic"
          },
          "doc": "Purpose: Choose the basic metadata schema while retaining field-data validation.\nValue: A switch with no following value.\nIf omitted: Apply the full metadata schema.\nConditions: A valid basic FASTA dataset may lack taxon.name and assembly accession/prefix for the full schema.\nExample: Enable --basic for the documented check basic metadata request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--basic"
          }
        },
        {
          "id": "example",
          "label": "Try the released example fallback",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--example"
          },
          "doc": "Purpose: On a missing input path, ask for the package's example dataset.\nValue: A switch with no following value.\nIf omitted: A missing input produces an error.\nConditions: The installed fallback meta.json is absent in this build; an existing explicit dataset takes precedence.\nExample: Enable --example for the documented try the released example fallback request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--example"
          }
        },
        {
          "id": "dataset",
          "label": "Input BlobDir",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the aligned field arrays and metadata from this dataset.\nValue: A prepared directory with meta.json, identifiers.json and the fields required by the task.\nIf omitted: Supply the dataset for data operations.\nConditions: Keep metadata and every referenced field together. Select the dataset rather than a single array JSON.\nExample: Use BasicBlobDir in the Validate a basic BlobDir example."
        },
        {
          "id": "metadata",
          "label": "Metadata file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Validate the named meta.json and sibling field files.\nValue: The actual meta.json from a prepared dataset.\nIf omitted: The directory route selects its meta.json automatically.\nConditions: Keep its original basename and all field JSONs adjacent. Passing a lone staged File cannot supply its siblings.\nExample: Use BasicBlobDir/meta.json in the Validate meta.json and its adjacent files example."
        },
        {
          "id": "placeholder",
          "label": "Absent path for example fallback",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1100,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the bundled-example fallback by supplying a name that is absent.\nValue: One missing runtime path token.\nIf omitted: A positional argument is required even with --example.\nConditions: The bundled example path is absent in this image. An existing target is validated directly even with the flag.\nExample: Use absent-example in the Inspect the packaged example fallback example."
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the full released validate usage and options.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "basic"
              },
              {
                "input": "example"
              },
              {
                "input": "dataset"
              },
              {
                "input": "metadata"
              },
              {
                "input": "placeholder"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "basic",
            "label": "Validate a basic BlobDir",
            "doc": "Supply the entire directory and select basic. Read VALID or the failure stage and diagnostic. The basic check detects a short array. An independently permuted array with its original length passed, as did FASTA replacements with missing records filled with zeros and a mismatched metadata span. Verify identifiers, field order, array lengths, and the sum of lengths against assembly.span separately.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "basic"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "basic"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the entire directory and select basic. Read VALID or the failure stage and diagnostic. The basic check detects a short array. An independently permuted array with its original length passed, as did FASTA replacements with missing records filled with zeros and a mismatched metadata span. Verify identifiers, field order, array lengths, and the sum of lengths against assembly.span separately.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BasicBlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "basic"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-basic",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "basic"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "example"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "metadata"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "placeholder"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/validate-basic/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/validate-short/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/validate-permuted/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/permuted/gc.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/after-add/meta.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-01/files/states/after-add/length.json"
            ]
          },
          {
            "key": "full",
            "label": "Validate a fully described BlobDir",
            "doc": "Supply a complete dataset with assembly.accession, assembly.prefix and taxon.name. Inspect stdout for VALID, stderr for details on failure, and the process exit code.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              }
            ],
            "common": [
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a complete dataset with assembly.accession, assembly.prefix and taxon.name. Inspect stdout for VALID, stderr for details on failure, and the process exit code.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-full",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "basic"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "example"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "metadata"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "placeholder"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/validate-full/stdout.txt"
            ]
          },
          {
            "key": "metadata-file",
            "label": "Validate meta.json and its adjacent files",
            "doc": "Use a runtime-visible meta.json with its field files adjacent. If CWL stages that file alone, use the directory form instead. The raw validator replaces the basename meta.json to locate linked JSON files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "metadata"
              },
              {
                "input": "basic"
              }
            ],
            "common": [
              {
                "input": "metadata"
              },
              {
                "input": "basic"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a runtime-visible meta.json with its field files adjacent. If CWL stages that file alone, use the directory form instead. The raw validator replaces the basename meta.json to locate linked JSON files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "BasicBlobDir/meta.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "basic"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-metadata-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "metadata"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "basic"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "example"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "placeholder"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/validate-meta-file/stdout.txt"
            ]
          },
          {
            "key": "example",
            "label": "Inspect the packaged example fallback",
            "doc": "Provide the --example switch and an absent path. This fixed image prints Validating example file, then a missing-file error. Inspect the saved diagnostic; use a real dataset for successful validation.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "placeholder"
              },
              {
                "input": "example"
              }
            ],
            "common": [
              {
                "input": "placeholder"
              },
              {
                "input": "example"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the --example switch and an absent path. This fixed image prints Validating example file, then a missing-file error. Inspect the saved diagnostic; use a real dataset for successful validation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "placeholder"
                    },
                    "value": "absent-example"
                  },
                  {
                    "ref": {
                      "input": "example"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-example",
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
                            "input": "placeholder"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "placeholder"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "example"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "basic"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "metadata"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/validate-example/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Print the full released validate usage and options.",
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
                "doc": "Print the full released validate usage and options.",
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "basic"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "example"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "metadata"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "placeholder"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-validate-help/stdout.txt"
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
      "id": "#view",
      "class": "CommandLineTool",
      "label": "BlobTools2 view",
      "doc": "Choose direct --plot for a local static image, --local for access through a browser, or another supported Viewer mode. The tag 4.5.5 ships Python CLI 4.5.4, host package 4.5.1 and Viewer assets 4.5.0. Dataset siblings can be exposed by hosting the parent directory; use a dedicated collection.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtools",
        "view"
      ],
      "inputs": [
        {
          "id": "plot",
          "label": "Use the Rust plot renderer",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--plot"
          },
          "doc": "Purpose: Render directly from local BlobDir fields with the bundled Rust library.\nValue: A switch with no following value.\nIf omitted: The upstream Viewer and a WebDriver path are used for image export or interaction.\nConditions: Use a dataset containing the fields required by the view. Direct rendering works independently of the packaged Firefox.\nExample: Enable --plot for the documented use the rust plot renderer request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plot"
          }
        },
        {
          "id": "view",
          "label": "View to render",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--view",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the plot or the initial Viewer panel.\nValue: A view name such as blob, cumulative or snail.\nIf omitted: The upstream default is blob.\nConditions: A blob chart needs usable numeric axes. Check available axis fields in meta.json. A single repeated native flag is represented per task.\nExample: Use snail in the Render a static local plot example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--view"
          }
        },
        {
          "id": "format",
          "label": "Image format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the output file encoding.\nValue: A native format name such as svg or png.\nIf omitted: The native default is png.\nConditions: The extension follows this value. Validate the file itself and check its field/axis settings.\nExample: Use svg in the Render a static local plot example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format"
          }
        },
        {
          "id": "out",
          "label": "Plot output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the directory for the exported images.\nValue: A writable path relative to the job working directory.\nIf omitted: Write images in the current directory.\nConditions: Confirm the file exists. The direct renderer and browser-based export have different filesystem and runtime requirements.\nExample: Use plots in the Render a static local plot example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out"
          }
        },
        {
          "id": "param",
          "label": "View parameter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--param",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override one view setting, such as the number of radial segments.\nValue: A single key=value token, for example segments=20.\nIf omitted: The renderer's own view settings apply.\nConditions: Select a name recognized by the chosen view. Changing a plot setting does not change the stored sequence records.\nExample: Use segments=20 in the Render a static local plot example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--param"
          }
        },
        {
          "id": "local",
          "label": "Print a local Viewer URL",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--local"
          },
          "doc": "Purpose: Start the local Viewer and API, and print a link for this client.\nValue: A switch with no following value.\nIf omitted: A no-mode invocation attempts a browser-driven export.\nConditions: Both services need free ports; Docker or Podman host access also needs explicit loopback mappings.\nExample: Enable --local for the documented print a local viewer url request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--local"
          }
        },
        {
          "id": "remote",
          "label": "Print remote session access details",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--remote"
          },
          "doc": "Purpose: Start the Viewer/API pair and report SSH forwarding information.\nValue: A switch with no following value.\nIf omitted: The local URL handling applies in other modes.\nConditions: Keep reported endpoints private; this mode still serves the local BlobDir and uses the actual allocated port pair.\nExample: Enable --remote for the documented print remote session access details request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remote"
          }
        },
        {
          "id": "interactive",
          "label": "Request the interactive browser",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--interactive"
          },
          "doc": "Purpose: Start a browser-driven interactive session.\nValue: A switch with no following value.\nIf omitted: No interactive browser is requested.\nConditions: The fixed image's Firefox fails to load libgtk-3.so.0 when queried. A URL from --local and an external browser provide a separate access route.\nExample: Enable --interactive for the documented request the interactive browser request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--interactive"
          }
        },
        {
          "id": "ports",
          "label": "Port search range",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--ports",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the candidate range for the internal API and Viewer.\nValue: Two integer ports separated by a hyphen, e.g. 8960-8965.\nIf omitted: Search 8000-8099. The implementation excludes the upper endpoint.\nConditions: Provide at least two free ports in the range; the first is assigned to the API and the next to the viewer. The printed session URL uses the viewer port.\nExample: Use 8960-8965 in the Serve a dataset for a local browser example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ports"
          }
        },
        {
          "id": "dataset",
          "label": "Input BlobDir",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the aligned field arrays and metadata from this dataset.\nValue: A prepared directory with meta.json, identifiers.json and the fields required by the task.\nIf omitted: Supply the dataset for data operations.\nConditions: Keep metadata and every referenced field together. Select the dataset rather than a single array JSON.\nExample: Use BlobDir in the Render a static local plot example."
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the full released view usage and options.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_plots",
          "label": "Plot files",
          "doc": "Look under the requested output directory. A blob plot uses DATASET.blob.SHAPE.FORMAT, other views use DATASET.VIEW.FORMAT. Match captures for SVG or PNG in the current or one child directory.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.svg",
              "*.png",
              "*/*.svg",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The additional WebDriver, preview, host URL and range/format combinations are listed in installed help. No human browser or visual acceptance was performed.",
          "Other observed native spellings outside these typed tasks: --driver, --driver-log, --host, --prefix, --preview, --timeout."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "plot"
              },
              {
                "input": "view"
              },
              {
                "input": "format"
              },
              {
                "input": "out"
              },
              {
                "input": "param"
              },
              {
                "input": "local"
              },
              {
                "input": "remote"
              },
              {
                "input": "interactive"
              },
              {
                "input": "ports"
              },
              {
                "input": "dataset"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "plot",
            "label": "Render a static local plot",
            "doc": "Choose --plot, a prepared BlobDir, and a view. The example writes a snail SVG under the job directory; inspect the SVG and the underlying identifiers and length values. A blob view additionally uses the configured axes.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "plot"
              },
              {
                "input": "view"
              },
              {
                "input": "format"
              },
              {
                "input": "out"
              },
              {
                "input": "param"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "plot"
              },
              {
                "input": "view"
              },
              {
                "input": "format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose --plot, a prepared BlobDir, and a view. The example writes a snail SVG under the job directory; inspect the SVG and the underlying identifiers and length values. A blob view additionally uses the configured axes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "snail"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "svg"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Choose --plot, a prepared BlobDir, and a view. The example writes a snail SVG under the job directory; inspect the SVG and the underlying identifiers and length values. A blob view additionally uses the configured axes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "snail"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "param"
                    },
                    "value": "segments=20"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-plot",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "plot"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "view"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "view"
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
                            "input": "format"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "format"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "local"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "remote"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "interactive"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "ports"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plots"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/python-snail/stdout.txt"
            ]
          },
          {
            "key": "export-browser",
            "label": "Export through the Viewer and a WebDriver",
            "doc": "Select the BlobDir, view and image format without --plot. This route needs the API, Viewer, WebDriver and a functioning browser; Firefox in the pinned image fails its library check. Use the direct renderer for an offline static image.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "view"
              },
              {
                "input": "format"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "view"
              },
              {
                "input": "format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the BlobDir, view and image format without --plot. This route needs the API, Viewer, WebDriver and a functioning browser; Firefox in the pinned image fails its library check. Use the direct renderer for an offline static image.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "cumulative"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "svg"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Select the BlobDir, view and image format without --plot. This route needs the API, Viewer, WebDriver and a functioning browser; Firefox in the pinned image fails its library check. Use the direct renderer for an offline static image.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "cumulative"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plots"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-export-browser",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "view"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "view"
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
                            "input": "format"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "format"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "plot"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "local"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "remote"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "interactive"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "ports"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plots"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/firefox-help/stderr.txt"
            ]
          },
          {
            "key": "local",
            "label": "Serve a dataset for a local browser",
            "doc": "Supply the dataset and local switch. Read the printed browser URL. The private test observed HTML and the correct identifier JSON via the two distinct ports. Keep the session running while using the viewer.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "local"
              },
              {
                "input": "ports"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "local"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the dataset and local switch. Read the printed browser URL. The private test observed HTML and the correct identifier JSON via the two distinct ports. Keep the session running while using the viewer.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply the dataset and local switch. Read the printed browser URL. The private test observed HTML and the correct identifier JSON via the two distinct ports. Keep the session running while using the viewer.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ports"
                    },
                    "value": "8960-8965"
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
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "local"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "plot"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "view"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "remote"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "interactive"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/files/sessions/local-view/result.json"
            ]
          },
          {
            "key": "remote",
            "label": "Show forwarding details for a remote session",
            "doc": "Supply the local BlobDir and remote switch. Use the port pair printed by the process and bind host-side forwards to loopback. This is a viewer access mode; the upstream analysis pipeline is separate.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "remote"
              },
              {
                "input": "ports"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "remote"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the local BlobDir and remote switch. Use the port pair printed by the process and bind host-side forwards to loopback. This is a viewer access mode; the upstream analysis pipeline is separate.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "remote"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply the local BlobDir and remote switch. Use the port pair printed by the process and bind host-side forwards to loopback. This is a viewer access mode; the upstream analysis pipeline is separate.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "remote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ports"
                    },
                    "value": "8960-8965"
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
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "remote"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "plot"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "view"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "local"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "interactive"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
            ]
          },
          {
            "key": "interactive",
            "label": "Request the container's interactive browser",
            "doc": "Choose a local BlobDir and the interactive switch. The Firefox component fails to load in this image. The external-browser local mode and direct renderer have separate evidence.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "interactive"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "interactive"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a local BlobDir and the interactive switch. The Firefox component fails to load in this image. The external-browser local mode and direct renderer have separate evidence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "interactive"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-interactive",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "interactive"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "plot"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "view"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "local"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "remote"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "ports"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/firefox-help/stderr.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Print the full released view usage and options.",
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
                "doc": "Print the full released view usage and options.",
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "plot"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "view"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "param"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "local"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "remote"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "interactive"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "ports"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
            ]
          },
          {
            "key": "plots",
            "label": "Plot files",
            "doc": "Look under the requested output directory. A blob plot uses DATASET.blob.SHAPE.FORMAT, other views use DATASET.VIEW.FORMAT. Match captures for SVG or PNG in the current or one child directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
            ]
          },
          {
            "key": "session",
            "label": "Local viewer and API session",
            "doc": "The running foreground process serves its dataset collection. The runner log and actual HTTP responses show the listening ports. A session is an ongoing side effect, with no result file.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-view-help/stdout.txt"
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
      "id": "#host",
      "class": "CommandLineTool",
      "label": "Host a local BlobToolKit collection",
      "doc": "Deprecated service for the local API and Viewer binaries. The wrapper's host subcommand and the separately installed helper share service behavior. Their --version reports differ.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtools",
        "host"
      ],
      "inputs": [
        {
          "id": "hostname",
          "label": "Browser-visible API hostname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--hostname",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Tell the Viewer where its client can reach the API.\nValue: A hostname such as localhost, without an http prefix.\nIf omitted: Use localhost.\nConditions: This sets the advertised client endpoint; the runtime's published host addresses have to be restricted separately.\nExample: Use localhost in the Host the prepared collection example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hostname"
          }
        },
        {
          "id": "port",
          "label": "Viewer HTTP port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--port"
          },
          "doc": "Purpose: Select the internal HTTP port serving the browser application.\nValue: An available TCP port number.\nIf omitted: The helper chooses 8080.\nConditions: Provide a distinct API port and a host mapping where applicable.\nExample: Use 8951 in the Host the prepared collection example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--port"
          }
        },
        {
          "id": "api",
          "label": "Data API port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--api-port"
          },
          "doc": "Purpose: Select the internal port where field JSON and related data are served.\nValue: An available TCP port number.\nIf omitted: The helper chooses 8000.\nConditions: The browser must be able to reach this address. Verify an actual field for the named dataset.\nExample: Use 8950 in the Host the prepared collection example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--api-port"
          }
        },
        {
          "id": "collection",
          "label": "Directory of BlobDirs",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the parent collection to serve.\nValue: One local directory containing one or more BlobDirs.\nIf omitted: The host requires a directory argument.\nConditions: Passing a BlobDir containing meta.json causes the host to serve its parent, including siblings. Use a dedicated collection.\nExample: Use collection in the Host the prepared collection example."
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the full released host usage and options.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "version",
          "label": "Read version information",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -89,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the BlobTools2 dispatcher version 4.5.4.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --version for the documented read version information request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other observed native spellings outside these typed tasks: -h."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "hostname"
              },
              {
                "input": "port"
              },
              {
                "input": "api"
              },
              {
                "input": "collection"
              },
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
            "key": "serve",
            "label": "Host the prepared collection",
            "doc": "Supply a dedicated directory of BlobDirs. Keep the process running, read the viewer URL, then verify that the API serves the requested name and values. For the bounded check the HTTP endpoint returned alpha and beta.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "collection"
              },
              {
                "input": "hostname"
              },
              {
                "input": "port"
              },
              {
                "input": "api"
              }
            ],
            "common": [
              {
                "input": "collection"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a dedicated directory of BlobDirs. Keep the process running, read the viewer URL, then verify that the API serves the requested name and values. For the bounded check the HTTP endpoint returned alpha and beta.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "collection"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "collection"
                    }
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply a dedicated directory of BlobDirs. Keep the process running, read the viewer URL, then verify that the API serves the requested name and values. For the bounded check the HTTP endpoint returned alpha and beta.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "collection"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "collection"
                    }
                  },
                  {
                    "ref": {
                      "input": "hostname"
                    },
                    "value": "localhost"
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 8951
                  },
                  {
                    "ref": {
                      "input": "api"
                    },
                    "value": 8950
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-serve",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "collection"
                      }
                    },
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-host-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "service"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-host-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/files/sessions/local-host/result.json"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Print the full released host usage and options.",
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
                "doc": "Print the full released host usage and options.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hostname"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "port"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "api"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "collection"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-host-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-host-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the BlobTools2 dispatcher version 4.5.4.",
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
                "doc": "Read the BlobTools2 dispatcher version 4.5.4.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hostname"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "port"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "api"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "collection"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-host-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-host-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/blobtools-host-version/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-host-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-host-help/stdout.txt"
            ]
          },
          {
            "key": "service",
            "label": "Local viewer and API session",
            "doc": "The running foreground process serves its dataset collection. The runner log and actual HTTP responses show the listening ports. A session is an ongoing side effect, with no result file.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/blobtools-host-help/stdout.txt"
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
      "id": "#btk",
      "class": "CommandLineTool",
      "label": "Navigate the btk dispatcher",
      "doc": "btk blobtools forwards to exactly the BlobTools2 executable. Choose the specific #create through #host entries for its data tasks. The optional btk pipeline selector cannot load the pipeline extra in this pinned image.",
      "baseCommand": [
        "taf-blobtoolkit",
        "btk"
      ],
      "inputs": [
        {
          "id": "tool",
          "label": "Subcommand family",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the forwarding route to the BlobTools2 executable.\nValue: The literal token blobtools.\nIf omitted: Bare btk prints its two command families and exits 1.\nConditions: Use btk blobtools as distinct words. #pipeline documents the unavailable optional family.\nExample: Use blobtools in the Read BlobTools2 help through btk example."
        },
        {
          "id": "topic",
          "label": "BlobTools2 subcommand",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose a subcommand whose detailed help is requested.\nValue: One of create, add, filter, host, replace, remove, validate or view.\nIf omitted: Without a topic the forwarded request shows the BlobTools2 root help.\nConditions: Use a command actually listed by the installed package.\nExample: Use validate in the Read BlobTools2 help through btk example."
        },
        {
          "id": "child_help",
          "label": "Forward a help request",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--help"
          },
          "doc": "Purpose: Request the selected child's help after its command token.\nValue: A switch with no following value.\nIf omitted: A child without arguments follows its own default behavior.\nConditions: This spelling is sent after blobtools or a named child, as in btk blobtools validate --help.\nExample: Enable --help for the documented forward a help request request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "version",
          "label": "Read version information",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--version"
          },
          "doc": "Purpose: Print blobtoolkit v4.5.4 as the dispatcher version inside the 4.5.5-r1 package.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --version for the documented read version information request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other observed native spellings outside these typed tasks: -h."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "tool"
              },
              {
                "input": "topic"
              },
              {
                "input": "child_help"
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
            "key": "menu",
            "label": "List the two dispatch families",
            "doc": "Give no arguments. The real dispatcher prints its menu on stdout and returns 1. Select blobtools for the working QC interface.",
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
                "doc": "Give no arguments. The real dispatcher prints its menu on stdout and returns 1. Select blobtools for the working QC interface.",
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
                        "op": "defined",
                        "ref": {
                          "input": "tool"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "topic"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "child_help"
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
                "doc": "Leave the tool name and topic unset and keep --help and --version off to list the dispatch choices.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-menu/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-menu/stdout.txt"
            ]
          },
          {
            "key": "forward",
            "label": "Read BlobTools2 help through btk",
            "doc": "Select blobtools and its help. Optionally name validate before --help to show the validator's specific options. The forwarded child owns the result and exit status.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tool"
              },
              {
                "input": "child_help"
              },
              {
                "input": "topic"
              }
            ],
            "common": [
              {
                "input": "tool"
              },
              {
                "input": "child_help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select blobtools and its help. Optionally name validate before --help to show the validator's specific options. The forwarded child owns the result and exit status.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tool"
                    },
                    "value": "blobtools"
                  },
                  {
                    "ref": {
                      "input": "child_help"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Select blobtools and its help. Optionally name validate before --help to show the validator's specific options. The forwarded child owns the result and exit status.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tool"
                    },
                    "value": "blobtools"
                  },
                  {
                    "ref": {
                      "input": "child_help"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "topic"
                    },
                    "value": "validate"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-forward",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "tool"
                      },
                      "value": "blobtools"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "child_help"
                      },
                      "value": true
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-menu/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-menu/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-blobtools-help/stdout.txt"
            ]
          },
          {
            "key": "root-help",
            "label": "Read the btk synopsis",
            "doc": "Pass --help without a dispatch family. The pinned btk writes the terse usage diagnostic and exits 1. Bare btk prints the actual list of families.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "child_help"
              }
            ],
            "common": [
              {
                "input": "child_help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass --help without a dispatch family. The pinned btk writes the terse usage diagnostic and exits 1. Bare btk prints the actual list of families.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "child_help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-root-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "child_help"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "tool"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "topic"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-menu/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-menu/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-help/stderr.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Print blobtoolkit v4.5.4 as the dispatcher version inside the 4.5.5-r1 package.",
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
                "doc": "Print blobtoolkit v4.5.4 as the dispatcher version inside the 4.5.5-r1 package.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "tool"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "topic"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "child_help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-menu/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-menu/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-version/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-menu/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/release-01/btk-menu/stdout.txt"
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
      "id": "#pipeline",
      "class": "CommandLineTool",
      "label": "Inspect the optional pipeline selector",
      "doc": "The selector is advertised by btk. blobtoolkit-pipeline is absent from the installed environment even though the wheel includes source-tree copies. The full production workflow is outside this package.",
      "baseCommand": [
        "taf-blobtoolkit",
        "btk",
        "pipeline"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Probe the installed optional selector. It exits 1 and reports the unavailable pipeline extra.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Probe the installed optional selector. It exits 1 and reports the unavailable pipeline extra.",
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
                "doc": "Probe the installed optional selector. It exits 1 and reports the unavailable pipeline extra.",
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
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/btk-pipeline/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/btk-pipeline/stderr.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/btk-pipeline/stderr.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/btk-pipeline/stderr.txt"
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
      "id": "#host-helper",
      "class": "CommandLineTool",
      "label": "Host a local BlobToolKit collection",
      "doc": "Deprecated service for the local API and Viewer binaries. The wrapper's host subcommand and the separately installed helper share service behavior. Their --version reports differ.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtoolkit-host"
      ],
      "inputs": [
        {
          "id": "hostname",
          "label": "Browser-visible API hostname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--hostname",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Tell the Viewer where its client can reach the API.\nValue: A hostname such as localhost, without an http prefix.\nIf omitted: Use localhost.\nConditions: This sets the advertised client endpoint; the runtime's published host addresses have to be restricted separately.\nExample: Use localhost in the Host the prepared collection example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hostname"
          }
        },
        {
          "id": "port",
          "label": "Viewer HTTP port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--port"
          },
          "doc": "Purpose: Select the internal HTTP port serving the browser application.\nValue: An available TCP port number.\nIf omitted: The helper chooses 8080.\nConditions: Provide a distinct API port and a host mapping where applicable.\nExample: Use 8951 in the Host the prepared collection example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--port"
          }
        },
        {
          "id": "api",
          "label": "Data API port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--api-port"
          },
          "doc": "Purpose: Select the internal port where field JSON and related data are served.\nValue: An available TCP port number.\nIf omitted: The helper chooses 8000.\nConditions: The browser must be able to reach this address. Verify an actual field for the named dataset.\nExample: Use 8950 in the Host the prepared collection example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--api-port"
          }
        },
        {
          "id": "collection",
          "label": "Directory of BlobDirs",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the parent collection to serve.\nValue: One local directory containing one or more BlobDirs.\nIf omitted: The host requires a directory argument.\nConditions: Passing a BlobDir containing meta.json causes the host to serve its parent, including siblings. Use a dedicated collection.\nExample: Use collection in the Host the prepared collection example."
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the full released host usage and options.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "version",
          "label": "Read version information",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -89,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the standalone host version 4.5.1.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --version for the documented read version information request.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other observed native spellings outside these typed tasks: -h."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "hostname"
              },
              {
                "input": "port"
              },
              {
                "input": "api"
              },
              {
                "input": "collection"
              },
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
            "key": "serve",
            "label": "Host the prepared collection",
            "doc": "Supply a dedicated directory of BlobDirs. Keep the process running, read the viewer URL, then verify that the API serves the requested name and values. For the bounded check the HTTP endpoint returned alpha and beta.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "collection"
              },
              {
                "input": "hostname"
              },
              {
                "input": "port"
              },
              {
                "input": "api"
              }
            ],
            "common": [
              {
                "input": "collection"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a dedicated directory of BlobDirs. Keep the process running, read the viewer URL, then verify that the API serves the requested name and values. For the bounded check the HTTP endpoint returned alpha and beta.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "collection"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "collection"
                    }
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply a dedicated directory of BlobDirs. Keep the process running, read the viewer URL, then verify that the API serves the requested name and values. For the bounded check the HTTP endpoint returned alpha and beta.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "collection"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "collection"
                    }
                  },
                  {
                    "ref": {
                      "input": "hostname"
                    },
                    "value": "localhost"
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 8951
                  },
                  {
                    "ref": {
                      "input": "api"
                    },
                    "value": 8950
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-serve",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "collection"
                      }
                    },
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/host-helper-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "service"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/host-helper-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/files/sessions/local-host/result.json"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Print the full released host usage and options.",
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
                "doc": "Print the full released host usage and options.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hostname"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "port"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "api"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "collection"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/host-helper-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/host-helper-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the standalone host version 4.5.1.",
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
                "doc": "Read the standalone host version 4.5.1.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "hostname"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "port"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "api"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "collection"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/host-helper-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/host-helper-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/host-helper-version/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/host-helper-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/host-helper-help/stdout.txt"
            ]
          },
          {
            "key": "service",
            "label": "Local viewer and API session",
            "doc": "The running foreground process serves its dataset collection. The runner log and actual HTTP responses show the listening ports. A session is an ongoing side effect, with no result file.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-01/host-helper-help/stdout.txt"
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
      "id": "#api",
      "class": "CommandLineTool",
      "label": "Read BlobDir fields via the raw local API",
      "doc": "The low-level binary starts with no command arguments. Its caller supplies BTK_API_PORT and BTK_FILE_PATH; the latter should be a dedicated dataset collection. In the bounded local test /api/v1/field/BlobDir/identifiers returned JSON. Do not use the wrapper job's empty working directory as a substitute for the collection.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtoolkit-api"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Raw service configuration is supplied by the calling environment. Host port mappings, network scope and daemon lifecycle are not configured by the form."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
            "key": "serve",
            "label": "Read BlobDir fields via the raw local API",
            "doc": "The low-level binary starts with no command arguments. Its caller supplies BTK_API_PORT and BTK_FILE_PATH; the latter should be a dedicated dataset collection. In the bounded local test /api/v1/field/BlobDir/identifiers returned JSON. Do not use the wrapper job's empty working directory as a substitute for the collection. Keep the foreground process running while using the local service. These environment settings are caller prerequisites; the current CWL form does not synthesize them.",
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
                "doc": "The low-level binary starts with no command arguments. Its caller supplies BTK_API_PORT and BTK_FILE_PATH; the latter should be a dedicated dataset collection. In the bounded local test /api/v1/field/BlobDir/identifiers returned JSON. Do not use the wrapper job's empty working directory as a substitute for the collection. Keep the foreground process running while using the local service. These environment settings are caller prerequisites; the current CWL form does not synthesize them.",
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
              "session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/files/services/api/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/files/services/api/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/files/services/api/result.json"
            ]
          },
          {
            "key": "session",
            "label": "Local viewer and API session",
            "doc": "The running foreground process serves its dataset collection. The runner log and actual HTTP responses show the listening ports. A session is an ongoing side effect, with no result file.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/files/services/api/result.json"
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
      "id": "#viewer",
      "class": "CommandLineTool",
      "label": "Serve the raw Viewer client",
      "doc": "The binary starts with no command arguments. Its caller supplies BTK_CLIENT_PORT, BTK_HOST and BTK_API_URL, directing the browser to a reachable companion API. An HTTP page alone does not verify data loading. Use #host to start both against a dedicated dataset collection.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtoolkit-viewer"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Raw service configuration is supplied by the calling environment. Host port mappings, network scope and daemon lifecycle are not configured by the form."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
            "key": "serve",
            "label": "Serve the raw Viewer client",
            "doc": "The binary starts with no command arguments. Its caller supplies BTK_CLIENT_PORT, BTK_HOST and BTK_API_URL, directing the browser to a reachable companion API. An HTTP page alone does not verify data loading. Use #host to start both against a dedicated dataset collection. Keep the foreground process running while using the local service. These environment settings are caller prerequisites; the current CWL form does not synthesize them.",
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
                "doc": "The binary starts with no command arguments. Its caller supplies BTK_CLIENT_PORT, BTK_HOST and BTK_API_URL, directing the browser to a reachable companion API. An HTTP page alone does not verify data loading. Use #host to start both against a dedicated dataset collection. Keep the foreground process running while using the local service. These environment settings are caller prerequisites; the current CWL form does not synthesize them.",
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
              "session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/files/services/viewer/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/files/services/viewer/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/files/services/viewer/result.json"
            ]
          },
          {
            "key": "session",
            "label": "Local viewer and API session",
            "doc": "The running foreground process serves its dataset collection. The runner log and actual HTTP responses show the listening ports. A session is an ongoing side effect, with no result file.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/files/services/viewer/result.json"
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
      "id": "#blobtk",
      "class": "CommandLineTool",
      "label": "Navigate the BlobTK Rust tools",
      "doc": "Select the Rust create, depth, filter, index, plot, snail, taxonomy or validate task. These are the 0.8.0 companion command names, distinct from btk and blobtools. The help subcommand can name a topic.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtk"
      ],
      "inputs": [
        {
          "id": "help_command",
          "label": "Help subcommand",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the Rust help dispatcher.\nValue: The literal token help.\nIf omitted: Use --help or select one of the eight task entries.\nConditions: The tool accepts a topic token after help.\nExample: Use help in the List Rust command topics example."
        },
        {
          "id": "topic",
          "label": "Help topic",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select one companion command's usage text.\nValue: A native subcommand name, e.g. depth.\nIf omitted: The help subcommand shows the root usage when no topic is supplied.\nConditions: An unknown topic produces an error.\nExample: Use depth in the List Rust command topics example."
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the Rust command list.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read version information",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -89,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the installed Rust utility version, blobtk 0.8.0.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --version for the documented read version information request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-V"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "help_command"
              },
              {
                "input": "topic"
              },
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
            "key": "topics",
            "label": "List Rust command topics",
            "doc": "Pass the help subcommand alone. Optionally add depth to display help for coverage data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help_command"
              },
              {
                "input": "topic"
              }
            ],
            "common": [
              {
                "input": "help_command"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass the help subcommand alone. Optionally add depth to display help for coverage data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help_command"
                    },
                    "value": "help"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Pass the help subcommand alone. Optionally add depth to display help for coverage data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help_command"
                    },
                    "value": "help"
                  },
                  {
                    "ref": {
                      "input": "topic"
                    },
                    "value": "depth"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-topics",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help_command"
                      },
                      "value": "help"
                    },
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/blobtk--help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/blobtk--help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/rust-help-menu/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the Rust command list.",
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
                "doc": "Read the Rust command list.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help_command"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "topic"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/blobtk--help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/blobtk--help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the installed Rust utility version, blobtk 0.8.0.",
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
                "doc": "Read the installed Rust utility version, blobtk 0.8.0.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help_command"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "topic"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/blobtk--help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/blobtk--help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/blobtk--version/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/blobtk--help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-02/blobtk--help/stdout.txt"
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
      "id": "#rust-create",
      "class": "CommandLineTool",
      "label": "Build a minimal BlobDir with BlobTK",
      "doc": "Use the native Rust FASTA reader to write its minimal dataset. Compare the creator and field definitions before using a BlobDir in another tool. For the same GCSWATN record both creators returned the same length and GC fraction, while Rust ncount was 3 and Python ncount was 1. This Rust BlobDir failed the Python basic schema on fields[0].type.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtk",
        "create"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read named source sequences for this operation.\nValue: One local assembly FASTA; use unique sequence identifiers.\nIf omitted: FASTA-driven tasks need an assembly file. A BlobDir or mapped-read task can use its own source.\nConditions: Use names matching accompanying data. Confirm which source is active when the command accepts multiple source types.\nExample: Use assembly.fa in the Create a minimal Rust dataset example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta",
            "short": "-a"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "busco",
          "label": "Existing BUSCO full table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--busco",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load previously measured ortholog outcomes alongside the assembly.\nValue: One versioned full_table.tsv with its header, statuses and matching record IDs.\nIf omitted: No BUSCO information is added.\nConditions: Compare record identifiers, distinct ortholog IDs, status values and the declared lineage size. The Rust snail control counted four IDs including an explicit Missing row, while Python used the header total of five. An unknown-contig row was accepted by Rust create and snail and increased the snail total with no increase in its complete count. Python add rejected that row.\nExample: Use full_table.tsv in the Create from FASTA with BUSCO annotations example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--busco",
            "short": "-b"
          }
        },
        {
          "id": "destination",
          "label": "New BlobDir path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the Rust-created metadata and per-record fields under this name.\nValue: An available writable directory path.\nIf omitted: Supply an explicit output for reproducible collection.\nConditions: The output naming and metadata differ from Python blobtools create.\nExample: Use RustBlobDir in the Create a minimal Rust dataset example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-d"
          }
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed BlobTK create options and named resources.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_dataset",
          "label": "New dataset directory",
          "doc": "Inspect the new directory, its metadata and field arrays. The collector matches *BlobDir in the job directory.",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "outputBinding": {
            "glob": [
              "*BlobDir"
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "fasta"
              },
              {
                "input": "busco"
              },
              {
                "input": "destination"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "fasta",
            "label": "Create a minimal Rust dataset",
            "doc": "Supply the assembly and a new output. Look for identifiers.json, gc.json, length.json, n.json, ncount.json and the matching metadata in that directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "destination"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "destination"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the assembly and a new output. Look for identifiers.json, gc.json, length.json, n.json, ncount.json and the matching metadata in that directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "RustBlobDir"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fasta",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "destination"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-create-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "dataset"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-create-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-create/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/files/inputs/assembly.fa",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/files/output/PyDir/ncount.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/files/output/RustDir/ncount.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/validate-rust-dir/stdout.txt"
            ]
          },
          {
            "key": "busco",
            "label": "Create from FASTA with BUSCO annotations",
            "doc": "Supply the assembly, matching completed BUSCO full table and a new output directory. Check the field names and identifiers in the resulting Rust BlobDir. Rust create accepted a marker on an unknown contig in a controlled test. Prefer exact assembly IDs. For rA:1-4 against rA, Rust create exited 0 but all three per-record arrays were empty in both tested producer headers. Compare identifiers.json to the nonempty per-record values before interpreting the output.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "busco"
              },
              {
                "input": "destination"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "busco"
              },
              {
                "input": "destination"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the assembly, matching completed BUSCO full table and a new output directory. Check the field names and identifiers in the resulting Rust BlobDir. Rust create accepted a marker on an unknown contig in a controlled test. Prefer exact assembly IDs. For rA:1-4 against rA, Rust create exited 0 but all three per-record arrays were empty in both tested producer headers. Compare identifiers.json to the nonempty per-record values before interpreting the output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "busco"
                    },
                    "value": {
                      "class": "File",
                      "location": "full_table.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "BuscoBlobDir"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-busco",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "busco"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "destination"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-create-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "dataset"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-create-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-create-busco/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/fixtures/compleasm.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/compleasm.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/snail/compleasm.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/snail/unknown.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/py-add-unknown/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/seq-range-compleasm/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/seq-range-busco/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/suffix-mixed/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/files/products/Rust-seq-range-compleasm/identifiers.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-names-01/files/products/Rust-seq-range-compleasm/any_odb12_busco.json"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed BlobTK create options and named resources.",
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
                "doc": "Read the installed BlobTK create options and named resources.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "destination"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-create-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-create-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-create-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-create-help/stdout.txt"
            ]
          },
          {
            "key": "dataset",
            "label": "New dataset directory",
            "doc": "Inspect the new directory, its metadata and field arrays. The collector matches *BlobDir in the job directory.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-create-help/stdout.txt"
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
      "id": "#rust-depth",
      "class": "CommandLineTool",
      "label": "Calculate per-reference or binned depth",
      "doc": "Compute depth over sequence intervals. The printed BED start is zero-based and the end is exclusive. With a bin size of zero each row spans its whole reference. A displayed 0.33 is rounded average coverage, not a number of reads.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtk",
        "depth"
      ],
      "inputs": [
        {
          "id": "bam",
          "label": "Coordinate-sorted BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--bam",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read alignments mapping read names onto the assembly targets.\nValue: One coordinate-sorted BAM with matching target names.\nIf omitted: Alignment-dependent tasks require either a suitable BAM or a supported CRAM route.\nConditions: The CWL input includes adjacent .csi and .bai indexes when present. Without a usable index, native code can try to create one; a read-only staging path can prevent this.\nExample: Use reads.bam in the Export full-reference depth example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam",
            "short": "-b"
          },
          "secondaryFiles": [
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": ".bai",
              "required": false
            }
          ]
        },
        {
          "id": "names",
          "label": "Selected sequence IDs",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict this Rust command to the named reference sequences.\nValue: A plain text file containing one assembly identifier per line.\nIf omitted: The depth command processes all targets when the list is omitted. Filtering scenarios supply it explicitly.\nConditions: These names are reference/assembly IDs. The output read list contains read names. The similarly named Python filter --list is ignored in this release.\nExample: Use names.txt in the Measure windows for selected target IDs example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--list",
            "short": "-i"
          }
        },
        {
          "id": "bin",
          "label": "Bin width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--bin-size"
          },
          "doc": "Purpose: Divide each selected reference into windows for depth reporting.\nValue: A nonnegative integer in bases. Zero uses the whole contig.\nIf omitted: The default is zero.\nConditions: The parser rejects negative bin sizes. Read interval boundaries with their values instead of treating rows as read counts.\nExample: Use 0 in the Export full-reference depth example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bin-size",
            "short": "-s"
          }
        },
        {
          "id": "bed",
          "label": "BED depth table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--bed",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save the depth values and their reference intervals.\nValue: A writable .bed file.\nIf omitted: Without a path check stdout for the release's default stream.\nConditions: The observed table uses four columns: reference, inclusive start, exclusive end and mean depth.\nExample: Use depth.bed in the Export full-reference depth example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed",
            "short": "-O"
          }
        },
        {
          "id": "cram",
          "label": "Source CRAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--cram",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read alignments from a CRAM container.\nValue: A local CRAM with reference names and sequence checksums matching the assembly.\nIf omitted: Use the BAM four-column depth or mapped-read task if the source is BAM.\nConditions: Supply the matching FASTA for reliable decoding. The 517-byte HTSlib control returned the same depth even when FASTA was omitted; other CRAM inputs can require it.\nExample: Use paired.cram in the Calculate depth from CRAM with a reference example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cram",
            "short": "-c"
          },
          "secondaryFiles": [
            {
              "pattern": ".crai",
              "required": false
            }
          ]
        },
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 24,
            "prefix": "--fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read named source sequences for this operation.\nValue: One local assembly FASTA; use unique sequence identifiers.\nIf omitted: FASTA-driven tasks need an assembly file. A BlobDir or mapped-read task can use its own source.\nConditions: Use names matching accompanying data. Confirm which source is active when the command accepts multiple source types.\nExample: Use cram-ref.fa in the Calculate depth from CRAM with a reference example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta",
            "short": "-a"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed BlobTK depth options and named resources.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_table",
          "label": "Exported files",
          "doc": "Inspect the job's named result and, for an index table, its accompanying .types.yaml. Other suffixes or paths require manual retrieval.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.txt",
              "*.json",
              "*.yaml",
              "*.bed"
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form covers one alignment source and one optional reference-ID list at a time."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "bam"
              },
              {
                "input": "names"
              },
              {
                "input": "bin"
              },
              {
                "input": "bed"
              },
              {
                "input": "cram"
              },
              {
                "input": "fasta"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonnegative-bin",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "bin"
              },
              "value": 0
            },
            "doc": "Choose zero for a whole-reference depth interval or a positive window size.",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt"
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
                    "input": "bin"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cram"
                      }
                    }
                  ]
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "depth",
            "label": "Export full-reference depth",
            "doc": "Select the source BAM and a BED output. Read one row per reference including the zero-depth reference in this fixture.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "bed"
              },
              {
                "input": "bin"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "bed"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the source BAM and a BED output. Read one row per reference including the zero-depth reference in this fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed"
                    },
                    "value": "depth.bed"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Select the source BAM and a BED output. Read one row per reference including the zero-depth reference in this fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed"
                    },
                    "value": "depth.bed"
                  },
                  {
                    "ref": {
                      "input": "bin"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-depth",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bed"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "bed"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "names"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cram"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-depth/command.json"
            ]
          },
          {
            "key": "bins",
            "label": "Measure windows for selected target IDs",
            "doc": "Supply the target list, sorted BAM, positive bin size and output filename. Four-base bins divide alpha into six rows; confirm the last bin and mean depths in the raw BED.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "names"
              },
              {
                "input": "bin"
              },
              {
                "input": "bed"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "names"
              },
              {
                "input": "bin"
              },
              {
                "input": "bed"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the target list, sorted BAM, positive bin size and output filename. Four-base bins divide alpha into six rows; confirm the last bin and mean depths in the raw BED.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "names.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "bin"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "bed"
                    },
                    "value": "bins.bed"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bins",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bin"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bed"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "bed"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cram"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-depth-three/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-04/depth-bin-negative/stderr.txt"
            ]
          },
          {
            "key": "stdout",
            "label": "Read depth on the default stream",
            "doc": "Give only the BAM and read the release's standard output. Supply --bed for an explicitly named file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              }
            ],
            "common": [
              {
                "input": "bam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give only the BAM and read the release's standard output. Supply --bed for an explicitly named file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "names"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bed"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cram"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/depth-stdout/stdout.txt"
            ]
          },
          {
            "key": "cram",
            "label": "Calculate depth from CRAM with a reference",
            "doc": "Supply the CRAM, its matching reference FASTA and a BED output. The fixture spans 20 reference positions with mean depth 1.05. This small control also worked without explicit FASTA; retain the matching reference for other CRAM sources.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cram"
              },
              {
                "input": "fasta"
              },
              {
                "input": "bed"
              }
            ],
            "common": [
              {
                "input": "cram"
              },
              {
                "input": "fasta"
              },
              {
                "input": "bed"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the CRAM, its matching reference FASTA and a BED output. The fixture spans 20 reference positions with mean depth 1.05. This small control also worked without explicit FASTA; retain the matching reference for other CRAM sources.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cram"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.cram"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "cram-ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed"
                    },
                    "value": "paired.bed"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cram",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cram"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bed"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "bed"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "names"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/extra-01/cram-depth/stderr.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed BlobTK depth options and named resources.",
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
                "doc": "Read the installed BlobTK depth options and named resources.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "names"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bed"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cram"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt"
            ]
          },
          {
            "key": "table",
            "label": "Exported files",
            "doc": "Inspect the job's named result and, for an index table, its accompanying .types.yaml. Other suffixes or paths require manual retrieval.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-depth-help/stdout.txt"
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
      "id": "#rust-filter",
      "class": "CommandLineTool",
      "label": "Select records by target identifiers",
      "doc": "This Rust selector reads its --list file. The related Python filter has different text-list behavior. Use the appropriate output flag or read-list path and check the corresponding actual files.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtk",
        "filter"
      ],
      "inputs": [
        {
          "id": "names",
          "label": "Selected sequence IDs",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict this Rust command to the named reference sequences.\nValue: A plain text file containing one assembly identifier per line.\nIf omitted: The depth command processes all targets when the list is omitted. Filtering scenarios supply it explicitly.\nConditions: These names are reference/assembly IDs. The output read list contains read names. The similarly named Python filter --list is ignored in this release.\nExample: Use names.txt in the Filter a source FASTA by reference names example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--list",
            "short": "-i"
          }
        },
        {
          "id": "bam",
          "label": "Coordinate-sorted BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--bam",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read alignments mapping read names onto the assembly targets.\nValue: One coordinate-sorted BAM with matching target names.\nIf omitted: Alignment-dependent tasks require either a suitable BAM or a supported CRAM route.\nConditions: The CWL input includes adjacent .csi and .bai indexes when present. Without a usable index, native code can try to create one; a read-only staging path can prevent this.\nExample: Use reads.bam in the Filter mapped reads into FASTQ example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam",
            "short": "-b"
          },
          "secondaryFiles": [
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": ".bai",
              "required": false
            }
          ]
        },
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read named source sequences for this operation.\nValue: One local assembly FASTA; use unique sequence identifiers.\nIf omitted: FASTA-driven tasks need an assembly file. A BlobDir or mapped-read task can use its own source.\nConditions: Use names matching accompanying data. Confirm which source is active when the command accepts multiple source types.\nExample: Use assembly.fa in the Filter a source FASTA by reference names example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta",
            "short": "-a"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "fastq",
          "label": "Source FASTQ",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--fastq",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the FASTQ containing reads to select by their mapping.\nValue: One FASTQ with query names matching the BAM.\nIf omitted: No read-file export is possible without its source reads.\nConditions: This form models the single-read-file route. The following mate, when used natively, must match in order.\nExample: Use reads.fq in the Filter mapped reads into FASTQ example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fastq",
            "short": "-f"
          }
        },
        {
          "id": "emit_fasta",
          "label": "Write filtered FASTA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--fasta-out"
          },
          "doc": "Purpose: Emit selected reference sequences.\nValue: A switch with no following value.\nIf omitted: No filtered FASTA output is selected.\nConditions: Provide a source FASTA and readable identifier list.\nExample: Enable --fasta-out for the documented write filtered fasta request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta-out",
            "short": "-A"
          }
        },
        {
          "id": "emit_fastq",
          "label": "Write filtered FASTQ",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--fastq-out"
          },
          "doc": "Purpose: Emit reads mapped to the selected reference IDs.\nValue: A switch with no following value.\nIf omitted: No filtered FASTQ output is selected.\nConditions: Provide matched reads, alignment and reference identifiers.\nExample: Enable --fastq-out for the documented write filtered fastq request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fastq-out",
            "short": "-F"
          }
        },
        {
          "id": "suffix",
          "label": "Inserted filename suffix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--suffix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the part added to filenames next to the source files.\nValue: A single filename component.\nIf omitted: The default suffix is filtered.\nConditions: The source directory must be writable.\nExample: Use short in the Filter a source FASTA by reference names example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--suffix",
            "short": "-S"
          }
        },
        {
          "id": "reads",
          "label": "Read ID file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 32,
            "prefix": "--read-list",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write mapped read names for the listed reference sequences.\nValue: A writable text output filename.\nIf omitted: No explicit read-name file is emitted.\nConditions: This output lists read names, whereas --list supplies reference names.\nExample: Use reads.txt in the List mapped read identifiers example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-list",
            "short": "-O"
          }
        },
        {
          "id": "cram",
          "label": "Source CRAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 36,
            "prefix": "--cram",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read alignments from a CRAM container.\nValue: A local CRAM with reference names and sequence checksums matching the assembly.\nIf omitted: Use the BAM four-column depth or mapped-read task if the source is BAM.\nConditions: Supply the matching FASTA for reliable decoding. The 517-byte HTSlib control returned the same depth even when FASTA was omitted; other CRAM inputs can require it.\nExample: Use paired.cram in the Export read names using a CRAM reference example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cram",
            "short": "-c"
          },
          "secondaryFiles": [
            {
              "pattern": ".crai",
              "required": false
            }
          ]
        },
        {
          "id": "mate",
          "label": "Second source FASTQ",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 40,
            "prefix": "--fastq2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply reads for the second mate in a paired-file export.\nValue: A FASTQ in the same read-name order as the first file.\nIf omitted: The single-FASTQ route reads only its one input.\nConditions: Use distinct source files with matching names and inspect both suffixed outputs.\nExample: Use pair2.fq in the Filter both aligned mates example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fastq2",
            "short": "-r"
          }
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed BlobTK filter options and named resources.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_table",
          "label": "Exported files",
          "doc": "Inspect the job's named result and, for an index table, its accompanying .types.yaml. Other suffixes or paths require manual retrieval.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.txt",
              "*.json",
              "*.yaml",
              "*.bed"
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "FASTA, BAM/CRAM-mapped read selection, paired FASTQ and read-name export are covered. Other flag combinations require separate checking."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "names"
              },
              {
                "input": "bam"
              },
              {
                "input": "fasta"
              },
              {
                "input": "fastq"
              },
              {
                "input": "emit_fasta"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "suffix"
              },
              {
                "input": "reads"
              },
              {
                "input": "cram"
              },
              {
                "input": "mate"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "assembly",
            "label": "Filter a source FASTA by reference names",
            "doc": "Provide a plain list and FASTA; turn on FASTA export. Verify the actual suffixed FASTA beside its source.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "names"
              },
              {
                "input": "fasta"
              },
              {
                "input": "emit_fasta"
              },
              {
                "input": "suffix"
              }
            ],
            "common": [
              {
                "input": "names"
              },
              {
                "input": "fasta"
              },
              {
                "input": "emit_fasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a plain list and FASTA; turn on FASTA export. Verify the actual suffixed FASTA beside its source.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "names.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_fasta"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Provide a plain list and FASTA; turn on FASTA export. Verify the actual suffixed FASTA beside its source.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "names.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_fasta"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "suffix"
                    },
                    "value": "short"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assembly",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "emit_fasta"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "emit_fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "reads"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cram"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "beside"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-filter-fasta/command.json"
            ]
          },
          {
            "key": "reads",
            "label": "Filter mapped reads into FASTQ",
            "doc": "Provide the target name list, original BAM and single source FASTQ, then request FASTQ output. Two of three input reads map to alpha in the fixture.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "names"
              },
              {
                "input": "bam"
              },
              {
                "input": "fastq"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "suffix"
              }
            ],
            "common": [
              {
                "input": "names"
              },
              {
                "input": "bam"
              },
              {
                "input": "fastq"
              },
              {
                "input": "emit_fastq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the target name list, original BAM and single source FASTQ, then request FASTQ output. Two of three input reads map to alpha in the fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "names.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "fastq"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Provide the target name list, original BAM and single source FASTQ, then request FASTQ output. Two of three input reads map to alpha in the fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "names.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "fastq"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "suffix"
                    },
                    "value": "short"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reads",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fastq"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "emit_fastq"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "emit_fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "reads"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cram"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "beside"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-filter-reads/stdout.txt"
            ]
          },
          {
            "key": "read-names",
            "label": "List mapped read identifiers",
            "doc": "Provide target IDs, BAM and a text output filename. The alpha fixture yields one r01 and one r02. The order can vary between launches. Use the IDs when comparing independent exports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "names"
              },
              {
                "input": "bam"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "names"
              },
              {
                "input": "bam"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide target IDs, BAM and a text output filename. The alpha fixture yields one r01 and one r02. The order can vary between launches. Use the IDs when comparing independent exports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "names.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": "reads.txt"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-read-names",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "reads"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "reads"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "emit_fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "emit_fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "suffix"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cram"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-read-list/command.json"
            ]
          },
          {
            "key": "paired",
            "label": "Filter both aligned mates",
            "doc": "Supply the two distinct FASTQ files, target list and matching BAM. Enable read export; both suffixed outputs must contain the same retained identifiers in the expected order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "names"
              },
              {
                "input": "bam"
              },
              {
                "input": "fastq"
              },
              {
                "input": "mate"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "suffix"
              }
            ],
            "common": [
              {
                "input": "names"
              },
              {
                "input": "bam"
              },
              {
                "input": "fastq"
              },
              {
                "input": "mate"
              },
              {
                "input": "emit_fastq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the two distinct FASTQ files, target list and matching BAM. Enable read export; both suffixed outputs must contain the same retained identifiers in the expected order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "names.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "fastq"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply the two distinct FASTQ files, target list and matching BAM. Enable read export; both suffixed outputs must contain the same retained identifiers in the expected order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "names.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "fastq"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "suffix"
                    },
                    "value": "selected"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fastq"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "emit_fastq"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "emit_fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "reads"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cram"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "beside"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/extra-01/bam-paired/stdout.txt"
            ]
          },
          {
            "key": "cram",
            "label": "Export read names using a CRAM reference",
            "doc": "Supply the CRAM, corresponding reference FASTA, target list and output filename. The synthetic ref target produced the read name seq.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "names"
              },
              {
                "input": "cram"
              },
              {
                "input": "fasta"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "names"
              },
              {
                "input": "cram"
              },
              {
                "input": "fasta"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the CRAM, corresponding reference FASTA, target list and output filename. The synthetic ref target produced the read name seq.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "cram-ids.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "cram"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.cram"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "cram-ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": "read-names.txt"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cram",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cram"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "reads"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "reads"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "emit_fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "emit_fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "suffix"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/extra-01/cram-names/stderr.txt"
            ]
          },
          {
            "key": "cram-fastq",
            "label": "Write a FASTQ from CRAM-mapped reads",
            "doc": "Supply CRAM, the corresponding reference, a matching source read file, and selected target IDs. Request FASTQ output and inspect the suffixed FASTQ beside its source.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "names"
              },
              {
                "input": "cram"
              },
              {
                "input": "fasta"
              },
              {
                "input": "fastq"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "suffix"
              }
            ],
            "common": [
              {
                "input": "names"
              },
              {
                "input": "cram"
              },
              {
                "input": "fasta"
              },
              {
                "input": "fastq"
              },
              {
                "input": "emit_fastq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply CRAM, the corresponding reference, a matching source read file, and selected target IDs. Request FASTQ output and inspect the suffixed FASTQ beside its source.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "cram-ids.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "cram"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.cram"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "cram-ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "fastq"
                    },
                    "value": {
                      "class": "File",
                      "location": "cram-reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply CRAM, the corresponding reference, a matching source read file, and selected target IDs. Request FASTQ output and inspect the suffixed FASTQ beside its source.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "cram-ids.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "cram"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.cram"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "cram-ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "fastq"
                    },
                    "value": {
                      "class": "File",
                      "location": "cram-reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "suffix"
                    },
                    "value": "selected"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cram-fastq",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cram"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fastq"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "emit_fastq"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "emit_fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "reads"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "beside"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/extra-01/cram-fastq/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed BlobTK filter options and named resources.",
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
                "doc": "Read the installed BlobTK filter options and named resources.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "names"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "emit_fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "emit_fastq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "suffix"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "reads"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cram"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
            ]
          },
          {
            "key": "beside",
            "label": "Filtered source files",
            "doc": "The native filter places suffixed files beside the source FASTA or FASTQ. Check those paths and the actual retained names; staging may not provide a writable source parent.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
            ]
          },
          {
            "key": "table",
            "label": "Exported files",
            "doc": "Inspect the job's named result and, for an index table, its accompanying .types.yaml. Other suffixes or paths require manual retrieval.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-filter-help/stdout.txt"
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
      "id": "#plot",
      "class": "CommandLineTool",
      "label": "Render a plot or export snail statistics",
      "doc": "Read a prepared BlobDir and choose a view. Use #rust-snail when the source is FASTA. Compare output fields directly: the Python filter baseComposition.gc and the Rust snail GC field can have different denominators.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtk",
        "plot"
      ],
      "inputs": [
        {
          "id": "dataset",
          "label": "Input BlobDir",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--blobdir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load indexes and fields from an established dataset.\nValue: One BlobDir with meta.json and the field files required by this operation.\nIf omitted: Select the FASTA route where the particular task provides one; a BlobDir-only task requires it.\nConditions: Read identifiers.json for field order and meta.json for the dataset's plot defaults.\nExample: Use BlobDir in the Render an assembly scatter plot example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--blobdir",
            "short": "-d"
          }
        },
        {
          "id": "view",
          "label": "Plot type",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--view",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a scatter/blob, cumulative, legend or radial snail visualization.\nValue: One of blob, cumulative, legend and snail.\nIf omitted: The Rust plot parser requires --view.\nConditions: Select a dataset with the fields used by this plot. A missing field or an empty series can affect rendering.\nExample: Use blob in the Render an assembly scatter plot example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--view",
            "short": "-v"
          }
        },
        {
          "id": "output",
          "label": "Plot output filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose how the renderer serializes the selected view.\nValue: One filename ending in .svg, .png, .json or .yaml; use .svg for the image examples.\nIf omitted: The tested cumulative call without a name writes output.svg in the job directory.\nConditions: Read the actual file and ensure its format matches the extension. JSON for snail supplies numeric fields and bin summaries.\nExample: Use scatter.svg in the Render an assembly scatter plot example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "shape",
          "label": "Blob plot shape",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--shape",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose round or grid marks for the blob view.\nValue: circle or grid.\nIf omitted: Use the renderer's own default shape.\nConditions: A grid view uses window data as appropriate. The demonstrated scatter uses circle.\nExample: Use circle in the Render an assembly scatter plot example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--shape"
          }
        },
        {
          "id": "segments",
          "label": "Snail segments",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--segments"
          },
          "doc": "Purpose: Set how many bins divide the radial display or exported snail statistics.\nValue: A positive integer segment count, such as 20 for the tiny fixture. Zero aborts the tested snail JSON export.\nIf omitted: The native default is 1000.\nConditions: Record the segment count with the JSON. On the same four-record FASTA the top-level GC values for 1, 20 and 1000 segments were 0.304, 0.261 and 0.174. The raw unresolved count divided by span stayed 7/23. The segment-dependent GC is unsuitable as a sequence-wide GC fraction.\nExample: Use 20 in the Read the numerical snail-plot data example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--segments",
            "short": "-s"
          }
        },
        {
          "id": "filter",
          "label": "Field selection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--filter",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict the input records before calculating the plot.\nValue: A field and inclusive bound, such as length:min=12, or the older length--Min=12 form.\nIf omitted: Use all records.\nConditions: Check chosen field IDs, retained identifiers and the resulting plot. The Rust and Python filtering implementations differ.\nExample: Use length:min=12 in the Render an assembly scatter plot example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--filter",
            "short": "-f"
          }
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed BlobTK plot options and named resources.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_plot",
          "label": "Exported plot or data",
          "doc": "Inspect the named output file according to its actual type. The collector supports listed suffixes in the CWL work directory. A numeric score or JSON on stdout is captured separately.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.svg",
              "*.png",
              "*.json",
              "*.yaml"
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "One filter and output are modeled. Palette, axis overrides, repeated outputs and other native visual settings are recorded in the option inventory.",
          "Other observed native spellings outside these typed tasks: --badge, --busco-numbers, --cat-count, --cat-order, --category, --color, --decimal-precision, --hist-height, --legend, --max-scaffold, --max-span, --origin, --palette, --reducer-function, --reference, --resolution, --rounding, --scale-factor, --scale-function, --score-type, --show-numbers, --show-score, --significant-digits, --synonyms, --window-size, --x-field, --x-limit, --y-field, --y-limit, --z-field, -c, -w, -x, -y, -z."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "dataset"
              },
              {
                "input": "view"
              },
              {
                "input": "output"
              },
              {
                "input": "shape"
              },
              {
                "input": "segments"
              },
              {
                "input": "filter"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "recognized-view",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "view"
                  },
                  "value": "blob"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "view"
                  },
                  "value": "cumulative"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "view"
                  },
                  "value": "legend"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "view"
                  },
                  "value": "snail"
                }
              ]
            },
            "doc": "Choose one of the four view names accepted by the Rust parser.",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "view"
              }
            }
          },
          {
            "key": "positive-snail-segments",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "segments"
              },
              "value": 0
            },
            "doc": "A snail rendering requires a positive segment count. Zero aborts the tested JSON export.",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt"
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
                    "input": "segments"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "view"
                  },
                  "value": "snail"
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "blob",
            "label": "Render an assembly scatter plot",
            "doc": "Supply the BlobDir, blob view and output. This example has a GC axis, length and reads_cov in the prepared dataset. Read the exported SVG and the fields actually assigned to the axes.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "view"
              },
              {
                "input": "output"
              },
              {
                "input": "shape"
              },
              {
                "input": "filter"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "view"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the BlobDir, blob view and output. This example has a GC axis, length and reads_cov in the prepared dataset. Read the exported SVG and the fields actually assigned to the axes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "blob"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "scatter.svg"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply the BlobDir, blob view and output. This example has a GC axis, length and reads_cov in the prepared dataset. Read the exported SVG and the fields actually assigned to the axes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "blob"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "scatter.svg"
                  },
                  {
                    "ref": {
                      "input": "shape"
                    },
                    "value": "circle"
                  },
                  {
                    "ref": {
                      "input": "filter"
                    },
                    "value": "length:min=12"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-blob",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "view"
                      },
                      "value": "blob"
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "segments"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-plot-scatter/command.json"
            ]
          },
          {
            "key": "cumulative",
            "label": "Render cumulative lengths",
            "doc": "Give the BlobDir, cumulative view and an SVG name. Compare lengths against length.json and the selected record set.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "view"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "view"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the BlobDir, cumulative view and an SVG name. Compare lengths against length.json and the selected record set.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "cumulative"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "cumulative.svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cumulative",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "view"
                      },
                      "value": "cumulative"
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "shape"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "segments"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "filter"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-plot/command.json"
            ]
          },
          {
            "key": "legend",
            "label": "Export the category legend",
            "doc": "Use a BlobDir with a category, the legend view and an SVG target. Interpret the legend against that dataset's category keys and palette.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "view"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "view"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a BlobDir with a category, the legend view and an SVG target. Interpret the legend against that dataset's category keys and palette.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "legend"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "legend.svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-legend",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "view"
                      },
                      "value": "legend"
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "shape"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "segments"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "filter"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-plot-legend/command.json"
            ]
          },
          {
            "key": "snail",
            "label": "Read the numerical snail-plot data",
            "doc": "Choose the snail view and a JSON filename. Inspect assembly span, ATGC, N, GC, auN, reported score and the binned values. Change output extension to obtain an image.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "view"
              },
              {
                "input": "output"
              },
              {
                "input": "segments"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "view"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the snail view and a JSON filename. Inspect assembly span, ATGC, N, GC, auN, reported score and the binned values. Change output extension to obtain an image.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "snail"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "snail.json"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Choose the snail view and a JSON filename. Inspect assembly span, ATGC, N, GC, auN, reported score and the binned values. Change output extension to obtain an image.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "snail"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "snail.json"
                  },
                  {
                    "ref": {
                      "input": "segments"
                    },
                    "value": 20
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-snail",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "view"
                      },
                      "value": "snail"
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "shape"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "filter"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-plot-snail/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-04/plot-zero/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-04/files/outputs/snail1.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-04/files/outputs/snail20.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/files/output/plot-fasta.json"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed BlobTK plot options and named resources.",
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
                "doc": "Read the installed BlobTK plot options and named resources.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "view"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "output"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "shape"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "segments"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "filter"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt"
            ]
          },
          {
            "key": "plot",
            "label": "Exported plot or data",
            "doc": "Inspect the named output file according to its actual type. The collector supports listed suffixes in the CWL work directory. A numeric score or JSON on stdout is captured separately.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-plot-help/stdout.txt"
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
      "id": "#rust-snail",
      "class": "CommandLineTool",
      "label": "Calculate or display a snail score",
      "doc": "Choose one assembly source. The native program accepted combined FASTA and BlobDir arguments and used the BlobDir in the measured case. Tasks below present each source explicitly. An identical source and reference path returned an error.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtk",
        "snail"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read named source sequences for this operation.\nValue: One local assembly FASTA; use unique sequence identifiers.\nIf omitted: FASTA-driven tasks need an assembly file. A BlobDir or mapped-read task can use its own source.\nConditions: Use names matching accompanying data. Confirm which source is active when the command accepts multiple source types.\nExample: Use assembly.fa in the Calculate a compact assembly score from FASTA example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "dataset",
          "label": "Input BlobDir",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--blobdir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load indexes and fields from an established dataset.\nValue: One BlobDir with meta.json and the field files required by this operation.\nIf omitted: Select the FASTA route where the particular task provides one; a BlobDir-only task requires it.\nConditions: Read identifiers.json for field order and meta.json for the dataset's plot defaults.\nExample: Use BlobDir in the Read a score object from a BlobDir example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--blobdir",
            "short": "-d"
          }
        },
        {
          "id": "busco",
          "label": "Existing BUSCO full table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--busco",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load previously measured ortholog outcomes alongside the assembly.\nValue: One versioned full_table.tsv with its header, statuses and matching record IDs.\nIf omitted: No BUSCO information is added.\nConditions: Compare record identifiers, distinct ortholog IDs, status values and the declared lineage size. The Rust snail control counted four IDs including an explicit Missing row, while Python used the header total of five. An unknown-contig row was accepted by Rust create and snail and increased the snail total with no increase in its complete count. Python add rejected that row.\nExample: Use full_table.tsv in the Draw a snail plot from FASTA example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--busco"
          }
        },
        {
          "id": "reference",
          "label": "Reference assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--reference",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Compare against a separately supplied reference assembly.\nValue: A distinct reference FASTA for this typed file form; the native tool can also accept a reference BlobDir.\nIf omitted: No reference comparison is added.\nConditions: The same input and reference path is rejected. Use a reference appropriate for any scientific comparison.\nExample: Use other.fa in the Compare two distinct assembly resources example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reference"
          }
        },
        {
          "id": "output",
          "label": "Plot output filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose how the renderer serializes the selected view.\nValue: One filename ending in .svg, .png, .json or .yaml; use .svg for the image examples.\nIf omitted: The tested cumulative call without a name writes output.svg in the job directory.\nConditions: Read the actual file and ensure its format matches the extension. JSON for snail supplies numeric fields and bin summaries.\nExample: Use snail.svg in the Draw a snail plot from FASTA example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "segments",
          "label": "Snail segments",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--segments"
          },
          "doc": "Purpose: Set how many bins divide the radial display or exported snail statistics.\nValue: A positive integer segment count, such as 20 for the tiny fixture. Zero aborts the tested snail JSON export.\nIf omitted: The native default is 1000.\nConditions: Record the segment count with the JSON. On the same four-record FASTA the top-level GC values for 1, 20 and 1000 segments were 0.304, 0.261 and 0.174. The raw unresolved count divided by span stayed 7/23. The segment-dependent GC is unsuitable as a sequence-wide GC fraction.\nExample: Use 20 in the Draw a snail plot from FASTA example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--segments",
            "short": "-s"
          }
        },
        {
          "id": "name",
          "label": "Assembly display name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--assembly-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the label displayed for the tested assembly.\nValue: One human-readable label.\nIf omitted: The renderer uses the dataset or input filename.\nConditions: This label does not change source identifiers or numeric scores.\nExample: Use Example in the Draw a snail plot from FASTA example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--assembly-name",
            "short": "-n"
          }
        },
        {
          "id": "score",
          "label": "Print the compact score",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--score-only"
          },
          "doc": "Purpose: Print the selected score on stdout.\nValue: A switch with no following value.\nIf omitted: The normal output route generates plot files.\nConditions: Read it together with the selected source and score type. With the artificial FASTA, the observed base score was 0.58.\nExample: Enable --score-only for the documented print the compact score request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--score-only"
          }
        },
        {
          "id": "score_json",
          "label": "Print the score object",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--score-json"
          },
          "doc": "Purpose: Return the score ID, type and value as JSON on stdout.\nValue: A switch with no following value.\nIf omitted: The normal output route generates a plot unless another score mode is selected.\nConditions: The observed JSON value is a string, e.g. 0.62 rendered with limited precision; the numeric plot JSON can carry greater precision. Choose one stdout score mode.\nExample: Enable --score-json for the documented print the score object request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--score-json"
          }
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed BlobTK snail options and named resources.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_plot",
          "label": "Exported plot or data",
          "doc": "Inspect the named output file according to its actual type. The collector supports listed suffixes in the CWL work directory. A numeric score or JSON on stdout is captured separately.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.svg",
              "*.png",
              "*.json",
              "*.yaml"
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Alternate score adjustments, display-scale settings and a Directory reference remain in the original Rust help.",
          "Other observed native spellings outside these typed tasks: --badge, --busco-numbers, --decimal-precision, --filter, --max-scaffold, --max-span, --reference-name, --rounding, --scale-function, --score-type, --show-numbers, --show-score, --significant-digits, -f, -r."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "fasta"
              },
              {
                "input": "dataset"
              },
              {
                "input": "busco"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "segments"
              },
              {
                "input": "name"
              },
              {
                "input": "score"
              },
              {
                "input": "score_json"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-snail-segments",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "segments"
              },
              "value": 0
            },
            "doc": "A snail rendering requires a positive segment count. Zero aborts the tested JSON export.",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt"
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
                    "input": "segments"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "output"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "fasta",
            "label": "Calculate a compact assembly score from FASTA",
            "doc": "Supply the FASTA and select score-only. Inspect the numeric stdout and retain the source FASTA. The source-specific synthetic result was 0.58.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "score"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "score"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the FASTA and select score-only. Inspect the numeric stdout and retain the source FASTA. The source-specific synthetic result was 0.58.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "score"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fasta",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "score"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "reference"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "output"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "segments"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "name"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "score_json"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-snail-fasta/stdout.txt"
            ]
          },
          {
            "key": "directory",
            "label": "Read a score object from a BlobDir",
            "doc": "Select the prepared directory and JSON score. Read the id, score_type and value fields on stdout. The enriched example yielded the text value 0.62. In a separate same-FASTA comparison, the Python-created BlobDir gave 0.50, the Rust-created BlobDir and the FASTA each gave 0.38. Retain the source type, field files and score representation.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "score_json"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "score_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the prepared directory and JSON score. Read the id, score_type and value fields on stdout. The enriched example yielded the text value 0.62. In a separate same-FASTA comparison, the Python-created BlobDir gave 0.50, the Rust-created BlobDir and the FASTA each gave 0.38. Retain the source type, field files and score representation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "score_json"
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
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "score_json"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "reference"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "output"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "segments"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "name"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "score"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-snail-blobdir/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/snail-score-fasta/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/snail-score-py-dir/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/snail-score-rust-dir/stdout.txt"
            ]
          },
          {
            "key": "render",
            "label": "Draw a snail plot from FASTA",
            "doc": "Give the assembly and SVG target. Additional BUSCO or supported Compleasm table input, a short display name and the segment count annotate the display. Rust busco_total counted distinct IDs actually present, including an explicit Missing row. In the four-ID control busco_complete=2, busco_fragmented=1 and busco_duplicated=1. Unknown-contig marker IDs can change the denominator. Check the actual figure and its source files.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "output"
              },
              {
                "input": "segments"
              },
              {
                "input": "name"
              },
              {
                "input": "busco"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the assembly and SVG target. Additional BUSCO or supported Compleasm table input, a short display name and the segment count annotate the display. Rust busco_total counted distinct IDs actually present, including an explicit Missing row. In the four-ID control busco_complete=2, busco_fragmented=1 and busco_duplicated=1. Unknown-contig marker IDs can change the denominator. Check the actual figure and its source files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "snail.svg"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Give the assembly and SVG target. Additional BUSCO or supported Compleasm table input, a short display name and the segment count annotate the display. Rust busco_total counted distinct IDs actually present, including an explicit Missing row. In the four-ID control busco_complete=2, busco_fragmented=1 and busco_duplicated=1. Unknown-contig marker IDs can change the denominator. Check the actual figure and its source files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "snail.svg"
                  },
                  {
                    "ref": {
                      "input": "segments"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "name"
                    },
                    "value": "Example"
                  },
                  {
                    "ref": {
                      "input": "busco"
                    },
                    "value": {
                      "class": "File",
                      "location": "full_table.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-render",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "reference"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "score"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "score_json"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-snail-svg/command.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/fixtures/compleasm.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/summaries/compleasm.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/snail/compleasm.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/files/snail/unknown.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/independent/native-import-01/py-add-unknown/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-03/snail-long/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-03/snail-short/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-04/snail-zero/stderr.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-04/files/outputs/snail1.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-04/files/outputs/snail20.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/files/output/plot-fasta.json"
            ]
          },
          {
            "key": "reference",
            "label": "Compare two distinct assembly resources",
            "doc": "Supply the tested assembly FASTA and a different reference FASTA, then request an image. Inspect both sources and the output plot. Identical paths fail even if assigned different labels.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "segments"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the tested assembly FASTA and a different reference FASTA, then request an image. Inspect both sources and the output plot. Identical paths fail even if assigned different labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "other.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "reference.svg"
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply the tested assembly FASTA and a different reference FASTA, then request an image. Inspect both sources and the output plot. Identical paths fail even if assigned different labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "other.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "reference.svg"
                  },
                  {
                    "ref": {
                      "input": "segments"
                    },
                    "value": 20
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reference",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "name"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "score"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "score_json"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/reference-view/command.json"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed BlobTK snail options and named resources.",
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
                "doc": "Read the installed BlobTK snail options and named resources.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "busco"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "reference"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "output"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "segments"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "name"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "score"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "score_json"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt"
            ]
          },
          {
            "key": "plot",
            "label": "Exported plot or data",
            "doc": "Inspect the named output file according to its actual type. The collector supports listed suffixes in the CWL work directory. A numeric score or JSON on stdout is captured separately.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-snail-help/stdout.txt"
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
      "id": "#rust-index",
      "class": "CommandLineTool",
      "label": "Export GenomeHubs features or a schema",
      "doc": "This experimental Rust command can produce a local feature row table plus types metadata, or export the configuration schema. Read table start/end separately from the depth BED convention: the top-level alpha row in this fixture is 1–24.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtk",
        "index"
      ],
      "inputs": [
        {
          "id": "dataset",
          "label": "Indexed BlobDir",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--blobdir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read an established BlobDir to generate GenomeHubs feature records.\nValue: A BlobDir with assembly accession and the fields needed in the output table.\nIf omitted: Dataset rows require a source directory; schema export needs none.\nConditions: The example has complete local metadata and uses no NCBI accession lookup.\nExample: Use BlobDir in the Export local GenomeHubs feature rows example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--blobdir",
            "short": "-b"
          }
        },
        {
          "id": "taxid",
          "label": "Assembly taxon identifier",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--taxon-id",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Attach the supplied taxon ID to the index rows.\nValue: One taxon identifier such as 2 in the local artificial taxonomy.\nIf omitted: Derivation depends on input metadata. Supply an explicit identifier here.\nConditions: Use the dataset's own taxon. The output is a feature table, not a classification of the source records.\nExample: Use 2 in the Export local GenomeHubs feature rows example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxon-id",
            "short": "-t"
          }
        },
        {
          "id": "output",
          "label": "Index or schema output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save the requested feature index or schema to this name.\nValue: A .tsv name for rows or .json for a schema.\nIf omitted: Use an explicit destination in these tasks.\nConditions: A feature row table also writes its .types.yaml sidecar naming a prerequisite types definition.\nExample: Use features.tsv in the Export local GenomeHubs feature rows example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-O"
          }
        },
        {
          "id": "schema",
          "label": "Generate an index configuration schema",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--schema"
          },
          "doc": "Purpose: Export the configuration schema without requiring a dataset.\nValue: A switch with no following value.\nIf omitted: The command follows its feature-indexing mode.\nConditions: Select the output filename appropriate to this mode.\nExample: Enable --schema for the documented generate an index configuration schema request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--schema",
            "short": "-g"
          }
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed BlobTK index options and named resources.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_files",
          "label": "Exported files",
          "doc": "Inspect the job's named result and, for an index table, its accompanying .types.yaml. Other suffixes or paths require manual retrieval.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.txt",
              "*.json",
              "*.yaml",
              "*.bed"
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Remote accession lookup, BUSCO-directory indexing and custom window sets are outside these local basic inputs.",
          "Other observed native spellings outside these typed tasks: --accession, --busco, --window-size, -a, -u, -w."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "dataset"
              },
              {
                "input": "taxid"
              },
              {
                "input": "output"
              },
              {
                "input": "schema"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "features",
            "label": "Export local GenomeHubs feature rows",
            "doc": "Supply the BlobDir, taxon ID and output TSV. Validate the actual row count, header and .types.yaml. That YAML can require ATTR_feature.types.yaml for subsequent validation.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "taxid"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "taxid"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the BlobDir, taxon ID and output TSV. Validate the actual row count, header and .types.yaml. That YAML can require ATTR_feature.types.yaml for subsequent validation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "BlobDir"
                    }
                  },
                  {
                    "ref": {
                      "input": "taxid"
                    },
                    "value": "2"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "features.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-features",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "taxid"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "taxid"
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "schema"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-index-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-index-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-index-local/command.json"
            ]
          },
          {
            "key": "schema",
            "label": "Write the index configuration schema",
            "doc": "Select schema export and a JSON filename. Read the GHubsConfig document. This task needs no assembly or taxonomy files.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "schema"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "schema"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select schema export and a JSON filename. Read the GHubsConfig document. This task needs no assembly or taxonomy files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "schema"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "index-schema.json"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-schema",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "schema"
                      },
                      "value": true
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxid"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-index-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-index-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-index-schema/command.json"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed BlobTK index options and named resources.",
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
                "doc": "Read the installed BlobTK index options and named resources.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dataset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxid"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "output"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "schema"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-index-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-index-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-index-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-index-help/stdout.txt"
            ]
          },
          {
            "key": "files",
            "label": "Exported files",
            "doc": "Inspect the job's named result and, for an index table, its accompanying .types.yaml. Other suffixes or paths require manual retrieval.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-index-help/stdout.txt"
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
      "id": "#rust-taxonomy",
      "class": "CommandLineTool",
      "label": "Convert or serve a taxonomy",
      "doc": "Use the native experimental taxonomy reader for a prepared local backbone. Its resources and formats differ from the Python hit-assignment cache.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtk",
        "taxonomy"
      ],
      "inputs": [
        {
          "id": "taxonomy",
          "label": "Prepared taxonomy",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--taxdump",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a local NCBI taxonomy backbone.\nValue: A directory with nodes.dmp, names.dmp and merged.dmp for the demonstrated NCBI format.\nIf omitted: A taxonomy processing or service task needs a prepared source.\nConditions: Other documented formats can take different input shapes; the typed Directory example covers NCBI input.\nExample: Use tiny-ncbi in the Export a local NCBI backbone as JSONL example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxdump",
            "short": "-t"
          }
        },
        {
          "id": "format",
          "label": "Backbone format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--taxonomy-format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select which reader interprets the taxonomy files.\nValue: The Rust parser lists ncbi, gbif, ena, ott, genome-hubs and jsonl. The directory task here uses ncbi.\nIf omitted: If omitted, selection depends on the native parser. This form supplies ncbi explicitly.\nConditions: Use files matching the specified format; a filename extension alone does not establish it.\nExample: Use ncbi in the Export a local NCBI backbone as JSONL example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxonomy-format",
            "short": "-f"
          }
        },
        {
          "id": "out",
          "label": "Taxonomy output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--taxdump-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create a directory containing the converted or filtered taxonomy files.\nValue: A new directory name such as ExportedTaxonomy.\nIf omitted: No named export directory is selected.\nConditions: A path called taxonomy.jsonl still becomes a directory. Read nodes.jsonl inside it for the demonstrated output format.\nExample: Use ExportedTaxonomy in the Export a local NCBI backbone as JSONL example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxdump-out",
            "short": "-O"
          }
        },
        {
          "id": "outformat",
          "label": "Taxonomy export format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--output-format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the layout used to serialize the processed taxonomy.\nValue: Use jsonl in the demonstrated local export. Other named native formats have different layouts.\nIf omitted: Native output defaults depend on the route; the fixture explicitly requests jsonl.\nConditions: Inspect the contents of the resulting directory.\nExample: Use jsonl in the Export a local NCBI backbone as JSONL example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-format",
            "short": "-F"
          }
        },
        {
          "id": "api",
          "label": "Serve the local taxonomy",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--api"
          },
          "doc": "Purpose: Start the experimental taxonomy HTTP API using the prepared backbone.\nValue: A switch with no following value.\nIf omitted: The ordinary processing path is run instead.\nConditions: This is an ongoing service. Allocate a private local port and stop its own process when finished.\nExample: Enable --api for the documented serve the local taxonomy request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--api"
          }
        },
        {
          "id": "port",
          "label": "Taxonomy API port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--port"
          },
          "doc": "Purpose: Choose the TCP port listened on by the experimental service.\nValue: One available port number in 0 through 65535; a TCP port of zero requests a system-assigned port.\nIf omitted: With --api the native default is 3000.\nConditions: The isolated test verified that a listener was running. Its / and /health routes returned 404; those responses do not establish a successful lineage lookup.\nExample: Use 8973 in the Start the experimental local taxonomy API example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--port",
            "short": "-p"
          }
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed BlobTK taxonomy options and named resources.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_taxonomy_dir",
          "label": "Taxonomy export",
          "doc": "Read nodes.jsonl under the new directory; check row IDs, parent and lineage.",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "outputBinding": {
            "glob": [
              "*Taxonomy"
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The structured directory route covers NCBI. Config-driven merges, input-file-based GBIF/ENA/OTT/GenomeHubs formats and taxon selection remain in the pinned help.",
          "Other observed native spellings outside these typed tasks: --base-id, --config, --genomehubs_files, --leaf-id, --root-id, --xref-label, -b, -c, -g, -l, -r, -x."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "taxonomy"
              },
              {
                "input": "format"
              },
              {
                "input": "out"
              },
              {
                "input": "outformat"
              },
              {
                "input": "api"
              },
              {
                "input": "port"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "port-minimum",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "port"
              },
              "value": 0
            },
            "doc": "The local taxonomy API accepts unsigned 16-bit port numbers.",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt"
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
                    "input": "port"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "api"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "port-maximum",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "port"
              },
              "value": 65535
            },
            "doc": "The local taxonomy API accepts unsigned 16-bit port numbers.",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt"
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
                    "input": "port"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "api"
                  },
                  "value": true
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "convert",
            "label": "Export a local NCBI backbone as JSONL",
            "doc": "Select the tiny prepared directory, ncbi format, named destination and jsonl export. Read nodes.jsonl for the two records and their lineage arrays.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "taxonomy"
              },
              {
                "input": "format"
              },
              {
                "input": "out"
              },
              {
                "input": "outformat"
              }
            ],
            "common": [
              {
                "input": "taxonomy"
              },
              {
                "input": "format"
              },
              {
                "input": "out"
              },
              {
                "input": "outformat"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the tiny prepared directory, ncbi format, named destination and jsonl export. Read nodes.jsonl for the two records and their lineage arrays.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "taxonomy"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "tiny-ncbi"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "ncbi"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "ExportedTaxonomy"
                  },
                  {
                    "ref": {
                      "input": "outformat"
                    },
                    "value": "jsonl"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-convert",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "taxonomy"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "format"
                      },
                      "value": "ncbi"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "outformat"
                      },
                      "value": "jsonl"
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "api"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "port"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "taxonomy_dir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-taxonomy/command.json"
            ]
          },
          {
            "key": "serve",
            "label": "Start the experimental local taxonomy API",
            "doc": "Supply the taxonomy directory and ncbi format, then request the API. Inspect the service log and actual route responses. A listening socket alone is insufficient for an assertion about returned lineage data.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "taxonomy"
              },
              {
                "input": "format"
              },
              {
                "input": "api"
              },
              {
                "input": "port"
              }
            ],
            "common": [
              {
                "input": "taxonomy"
              },
              {
                "input": "format"
              },
              {
                "input": "api"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the taxonomy directory and ncbi format, then request the API. Inspect the service log and actual route responses. A listening socket alone is insufficient for an assertion about returned lineage data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "taxonomy"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "tiny-ncbi"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "ncbi"
                  },
                  {
                    "ref": {
                      "input": "api"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Supply the taxonomy directory and ncbi format, then request the API. Inspect the service log and actual route responses. A listening socket alone is insufficient for an assertion about returned lineage data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "taxonomy"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "tiny-ncbi"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "ncbi"
                  },
                  {
                    "ref": {
                      "input": "api"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 8973
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-serve",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "taxonomy"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "format"
                      },
                      "value": "ncbi"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "api"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outformat"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-04/files/services/taxonomy-api/result.json",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-04/tax-port-too-high/stderr.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed BlobTK taxonomy options and named resources.",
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
                "doc": "Read the installed BlobTK taxonomy options and named resources.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxonomy"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "outformat"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "api"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "port"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt"
            ]
          },
          {
            "key": "taxonomy_dir",
            "label": "Taxonomy export",
            "doc": "Read nodes.jsonl under the new directory; check row IDs, parent and lineage.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            }
          },
          {
            "key": "session",
            "label": "Local viewer and API session",
            "doc": "The running foreground process serves its dataset collection. The runner log and actual HTTP responses show the listening ports. A session is an ongoing side effect, with no result file.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-taxonomy-help/stdout.txt"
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
      "id": "#rust-validate",
      "class": "CommandLineTool",
      "label": "Validate a GenomeHubs file configuration",
      "doc": "Read the experimental Validation Report alongside the submitted table and property definitions. With two typed columns, four physical rows returned total 4, valid 3, invalid 2, blank 1 and exit 0. These categories overlap. Inspect exceptions/exceptions.jsonl for Partial, Invalid and Error records. A row of the wrong width can be recorded there while being skipped from total. Compare the TSV row count before using any reported denominator. This command can also export its schema. Choose #validate to check a Python BlobDir metadata file and per-field JSONs.",
      "baseCommand": [
        "taf-blobtoolkit",
        "blobtk",
        "validate"
      ],
      "inputs": [
        {
          "id": "taxonomy",
          "label": "Prepared taxonomy",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--taxdump",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a local NCBI taxonomy backbone.\nValue: A directory with nodes.dmp, names.dmp and merged.dmp for the demonstrated NCBI format.\nIf omitted: A taxonomy processing or service task needs a prepared source.\nConditions: Other documented formats can take different input shapes; the typed Directory example covers NCBI input.\nExample: Use tiny-ncbi in the Check a local taxonomy in dry-run mode example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxdump",
            "short": "-t"
          }
        },
        {
          "id": "format",
          "label": "Backbone format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--taxonomy-format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select which reader interprets the taxonomy files.\nValue: The Rust parser lists ncbi, gbif, ena, ott, genome-hubs and jsonl. The directory task here uses ncbi.\nIf omitted: If omitted, selection depends on the native parser. This form supplies ncbi explicitly.\nConditions: Use files matching the specified format; a filename extension alone does not establish it.\nExample: Use ncbi in the Check a local taxonomy in dry-run mode example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxonomy-format",
            "short": "-f"
          }
        },
        {
          "id": "schema",
          "label": "Configuration schema output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--schema",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the Rust validator's JSON Schema.\nValue: A writable .json filename.\nIf omitted: No schema file is requested.\nConditions: Schema export alone validates no assembly or TSV.\nExample: Use validate-schema.json in the Write the validator schema example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--schema",
            "short": "-S"
          }
        },
        {
          "id": "dry",
          "label": "Request the validator's dry run",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--dry-run"
          },
          "doc": "Purpose: Invoke the experimental validator without committing any external load.\nValue: A switch with no following value.\nIf omitted: The native validation path follows its arguments.\nConditions: A dry run with no file can be silent and return zero. Verify the actual type configuration, TSV and requested inputs.\nExample: Enable --dry-run for the documented request the validator's dry run request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dry-run",
            "short": "-d"
          }
        },
        {
          "id": "config",
          "label": "GenomeHubs input configuration",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--genomehubs_files",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the local types configuration for an existing data table.\nValue: One .types.yaml definition and its referenced TSV and any dependent definitions.\nIf omitted: No GenomeHubs configuration is submitted.\nConditions: The CWL input stages an adjacent same-stem TSV if present (example.types.yaml with example.tsv). Even with --dry-run the validator creates an exceptions file beside the input. Supply a disposable writable parent for the staged configuration. The offline read-only control failed with ReadOnlyFilesystem. Other table names and dependent definitions must be accessible beside the configuration. A bare TSV supplied as the configuration fails.\nExample: Use example.types.yaml in the Check a local data table and its types example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genomehubs_files",
            "short": "-g"
          },
          "secondaryFiles": [
            {
              "pattern": "^^.tsv",
              "required": false
            }
          ]
        },
        {
          "id": "help",
          "label": "Read command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -90,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed BlobTK validate options and named resources.\nValue: A switch with no following value.\nIf omitted: This information request is omitted.\nConditions: Use alone for the documented query.\nExample: Enable --help for the documented read command help request.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_files",
          "label": "Exported files",
          "doc": "Inspect the job's named result and, for an index table, its accompanying .types.yaml. Other suffixes or paths require manual retrieval.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.txt",
              "*.json",
              "*.yaml",
              "*.bed"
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
          "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Name-class policy, multiple input layouts, and skip-TSV behavior are left to the installed command help.",
          "Other observed native spellings outside these typed tasks: --name-classes, --skip-tsv, -k, -n."
        ],
        "missingOutputs": [
          "Collect only the indicated names or suffixes inside the CWL job. Read in-place changes, other names, browser sessions and files beside externally staged resources at their actual paths. Stderr stays in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md"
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
                "input": "taxonomy"
              },
              {
                "input": "format"
              },
              {
                "input": "schema"
              },
              {
                "input": "dry"
              },
              {
                "input": "config"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "schema",
            "label": "Write the validator schema",
            "doc": "Give a schema filename. Inspect the GHubsConfig JSON. No data files are required.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "schema"
              }
            ],
            "common": [
              {
                "input": "schema"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a schema filename. Inspect the GHubsConfig JSON. No data files are required.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "schema"
                    },
                    "value": "validate-schema.json"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-schema",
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
                            "input": "schema"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "schema"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxonomy"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "dry"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-validate-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-validate-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-validation-schema/command.json"
            ]
          },
          {
            "key": "types",
            "label": "Check a local data table and its types",
            "doc": "Give the types YAML and its adjacent source and dependencies. The single-property control reports total 2, valid 2; a nonnumeric length produced total 1, valid 0, invalid 1 and exit 0. With two properties the valid, invalid and blank counts can overlap, and malformed-width rows can disappear from total. Read the Validation Report counts on stdout and compare with the exact TSV and YAML, including missing dependencies.",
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
                "input": "dry"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "dry"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the types YAML and its adjacent source and dependencies. The single-property control reports total 2, valid 2; a nonnumeric length produced total 1, valid 0, invalid 1 and exit 0. With two properties the valid, invalid and blank counts can overlap, and malformed-width rows can disappear from total. Read the Validation Report counts on stdout and compare with the exact TSV and YAML, including missing dependencies.",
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
                      "location": "example.types.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "dry"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-types",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "config"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dry"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxonomy"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "schema"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-validate-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-validate-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/extra-01/validate-config/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/files/inputs/mixed/data.tsv",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/files/inputs/mixed/mixed.types.yaml",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/table-mixed-dry/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/files/output/mixed/exceptions/exceptions.jsonl",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/table-missing-dry/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/cross-version/native-own-02/table-extra-dry/stdout.txt"
            ]
          },
          {
            "key": "backbone",
            "label": "Check a local taxonomy in dry-run mode",
            "doc": "Give the local NCBI directory and choose its format with dry-run. Read the actual diagnostics; a zero exit without a requested table is not a count of validated table records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "taxonomy"
              },
              {
                "input": "format"
              },
              {
                "input": "dry"
              }
            ],
            "common": [
              {
                "input": "taxonomy"
              },
              {
                "input": "format"
              },
              {
                "input": "dry"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the local NCBI directory and choose its format with dry-run. Read the actual diagnostics; a zero exit without a requested table is not a count of validated table records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "taxonomy"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "tiny-ncbi"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "ncbi"
                  },
                  {
                    "ref": {
                      "input": "dry"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-backbone",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "taxonomy"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "format"
                      },
                      "value": "ncbi"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dry"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "schema"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-validate-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-validate-help/stdout.txt",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/native-03/rust-validate-tax/command.json"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed BlobTK validate options and named resources.",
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
                "doc": "Read the installed BlobTK validate options and named resources.",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "taxonomy"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "schema"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "dry"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-validate-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-validate-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for native messages, queries or the selected stdout data. The task identifies named outputs, including cases of successful silence.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-validate-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The runner log retains stderr, progress and errors. Inspect it together with exit status and actual output files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-validate-help/stdout.txt"
            ]
          },
          {
            "key": "files",
            "label": "Exported files",
            "doc": "Inspect the job's named result and, for an index table, its accompanying .types.yaml. Other suffixes or paths require manual retrieval.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/blobtoolkit/4.5.5-r1/rev-1/companions-01/rust-validate-help/stdout.txt"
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
