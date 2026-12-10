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
  "taffish:entryBasis": "The tagged bismark 3.1.0-r1 release supplies the Bismark wrapper, package menu, binary query and Bismark suite commands. This descriptor contains 15 processes. Each process records its parameter, usage and result coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/bismark",
    "name": "bismark",
    "version": "3.1.0-r1",
    "command": "taf-bismark"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "TAFFISH Bismark launcher",
      "doc": "Read packaging help or identity, or compile the wrapper. Use #align for alignment, #prepare for a reference, #extract for methylation calls, and #report or #summary for HTML. A bare first word in command mode names an executable. Use taf-bismark bismark prepare or taf-bismark bismark_genome_preparation for reference preparation.",
      "baseCommand": [
        "taf-bismark"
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
            "position": 10,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the packaged TAFFISH usage, command inventory and dispatch conventions.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 20,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the complete packaging identity 3.1.0-r1 and its TAFFISH repository.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        },
        {
          "id": "compile",
          "label": "Inspect the generated runner",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--compile"
          },
          "doc": "Purpose: Print the generated default runner command so its executable and arguments can be inspected.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --compile.",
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --bedGraph, --paired-end. See the version-specific help for their arguments.",
          "Use the named entries for individual data tasks. This entry covers the stated identity, usage and launcher queries."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Tagged wrapper queries and compile-only routing."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/launcher-01/result.json"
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
            "label": "Read command help",
            "doc": "Print the packaged TAFFISH usage, command inventory and dispatch conventions. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Print the packaged TAFFISH usage, command inventory and dispatch conventions. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/launcher-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/launcher-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Print the complete packaging identity 3.1.0-r1 and its TAFFISH repository. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Print the complete packaging identity 3.1.0-r1 and its TAFFISH repository. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/launcher-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/launcher-01/result.json"
            ]
          },
          {
            "key": "compile",
            "label": "Inspect the generated runner",
            "doc": "Print the generated default runner command so its executable and arguments can be inspected. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Print the generated default runner command so its executable and arguments can be inspected. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/launcher-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/launcher-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/launcher-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/launcher-01/result.json"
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
      "id": "#suite",
      "class": "CommandLineTool",
      "label": "Bismark suite menu and executable version",
      "doc": "Read the dispatcher menu, then choose #align for default or explicit alignment. The named tools #prepare, #dedup, #extract, #bedgraph, #cov2cyt, #bam2nuc, #nome, #filter, #consistency, #report and #summary can also be reached as bismark subcommands. Use bismark dedup for the short subcommand or run deduplicate_bismark directly. In this build bismark deduplicate_bismark --help returns aligner help. To pass --help to the default command use taf-bismark -- --help. Some generated file headers deliberately retain v0.25.1.",
      "baseCommand": [
        "taf-bismark",
        "bismark"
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
            "position": 10,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for bismark.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 20,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from bismark.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Use the named entries for individual data tasks. This entry covers the stated identity, usage and launcher queries."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
            "label": "Read command help",
            "doc": "Read the installed usage for bismark. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for bismark. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from bismark. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from bismark. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark-help/stdout.txt"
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
      "id": "#binary",
      "class": "CommandLineTool",
      "label": "Inspect the multicall Rust build",
      "doc": "Use --version for the full Rust-suite build ID, target architecture and build stamp. The external bismark shim prints a shorter compatibility version. Its underlying binary uses the same subcommand dispatch described by the suite menu.",
      "baseCommand": [
        "taf-bismark",
        "bismark.bin"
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
            "position": 10,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for bismark.bin.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 20,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from bismark.bin.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Use the named entries for individual data tasks. This entry covers the stated identity, usage and launcher queries."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
            "label": "Read command help",
            "doc": "Read the installed usage for bismark.bin. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for bismark.bin. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark.bin-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark.bin-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from bismark.bin. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from bismark.bin. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark.bin-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark.bin-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark.bin-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark.bin-help/stdout.txt"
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
      "id": "#align",
      "class": "CommandLineTool",
      "label": "Align bisulfite reads",
      "doc": "Choose a single-end or paired-end library, then match the aligner to the prepared reference. The classic bismark executable accepts the same alignment arguments without the align token. For suite navigation choose the suite help entry.",
      "baseCommand": [
        "taf-bismark",
        "bismark",
        "align"
      ],
      "inputs": [
        {
          "id": "genome",
          "label": "Prepared reference",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--genome",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Find the original genome and converted indexes.\nValue: A directory containing the original reference FASTA and its matching Bisulfite_Genome tree.\nIf omitted: The native CLI also accepts a positional genome. The checked forms require this field.\nConditions: Keep the original FASTA and both CT/GA index directories together.\nExample: Use genome-bowtie2 in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome"
          }
        },
        {
          "id": "reads",
          "label": "Single-end reads",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 130,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Map independent single-end input files.\nValue: One or more named FASTQ files from single-end libraries. This form passes each path as a separate argument.\nIf omitted: Use matched -1 and -2 inputs for a paired library.\nConditions: The checked single-end form uses FASTQ. Compressed FASTQ is supported by the release.\nExample: Use [\"reads.fq\"] in the indicated task."
        },
        {
          "id": "r1",
          "label": "First mates",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 110,
            "prefix": "-1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the forward member of each pair.\nValue: One FASTQ file with one first mate per fragment.\nIf omitted: Paired alignment requires the first mates.\nConditions: Select both -1 and -2 for one paired-end library. Supply the original mate order and matching read IDs.\nExample: Use R1.fq in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "short": "-1"
          }
        },
        {
          "id": "r2",
          "label": "Second mates",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 120,
            "prefix": "-2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the second member of each pair.\nValue: One FASTQ file with first-to-last order matching R1.\nIf omitted: Paired alignment requires the second mates.\nConditions: Select both -1 and -2 for one paired-end library. Supply the original mate order and matching read IDs.\nExample: Use R2.fq in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "short": "-2"
          }
        },
        {
          "id": "bowtie2",
          "label": "Bowtie 2",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--bowtie2"
          },
          "doc": "Purpose: Map the supplied reads with Bowtie 2.\nValue: A switch taking no following value.\nIf omitted: Bowtie 2 is the default when all backend switches are omitted.\nConditions: Use the Bowtie 2 index family.\nExample: Enable --bowtie2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bowtie2"
          }
        },
        {
          "id": "hisat2",
          "label": "HISAT2",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--hisat2"
          },
          "doc": "Purpose: Map the supplied reads with HISAT2.\nValue: A switch taking no following value.\nIf omitted: Bowtie 2 is the default when all backend switches are omitted.\nConditions: Use the HISAT2 index family.\nExample: Enable --hisat2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hisat2"
          }
        },
        {
          "id": "minimap2",
          "label": "Minimap2",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--minimap2"
          },
          "doc": "Purpose: Map the supplied reads with minimap2.\nValue: A switch taking no following value.\nIf omitted: Bowtie 2 is the default when all backend switches are omitted.\nConditions: Use the minimap2 index family. Ordinary bisulfite alignment with this backend accepts single-end reads.\nExample: Enable --minimap2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--minimap2"
          }
        },
        {
          "id": "rammap",
          "label": "The experimental rammap backend",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--rammap"
          },
          "doc": "Purpose: Map the supplied reads with the experimental rammap backend.\nValue: A switch taking no following value.\nIf omitted: Bowtie 2 is the default when all backend switches are omitted.\nConditions: Use the minimap2-prepared reference and single-end reads. The default packaged rammap path runs in process.\nExample: Enable --rammap.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rammap"
          }
        },
        {
          "id": "subprocess",
          "label": "External rammap process",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--rammap_subprocess"
          },
          "doc": "Purpose: Run the packaged rammap executable for the rammap path.\nValue: A switch taking no following value.\nIf omitted: The compiled rammap backend runs in process when --rammap is selected.\nConditions: Requires --rammap and single-end input.\nExample: Enable --rammap_subprocess.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rammap_subprocess"
          }
        },
        {
          "id": "outdir",
          "label": "Destination directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 90,
            "prefix": "--output_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the parent directory for the named products.\nValue: A writable directory path visible to the launched process.\nIf omitted: Use the current working directory.\nConditions: Create this directory before alignment or use the current writable directory.\nExample: Use out in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_dir",
            "short": "-o"
          }
        },
        {
          "id": "basename",
          "label": "Sample output stem",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--basename",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override the name derived from the reads.\nValue: A unique filename stem such as sample, without a directory component.\nIf omitted: Derive the result name from the reads and backend.\nConditions: For paired reads the BAM gains _pe and the report uses _PE_report.txt. With several single-end files, one --basename reuses the same BAM and report path for each file. A successful exit can leave only the last input's results.\nExample: Use sample in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--basename",
            "short": "-B"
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
            "position": 70,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for bismark align.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 80,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from bismark align.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Aligned records",
          "doc": "BAM holds mapped fragments with Bismark tags including XM. Without a basename, names follow the read stem and backend. A named sample gives sample.bam for single-end and sample_pe.bam for paired-end.",
          "outputBinding": {
            "glob": [
              "*.bam",
              "*/*.bam"
            ]
          }
        },
        {
          "id": "out_alignment_report",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Alignment and cytosine counts",
          "doc": "The _SE_report.txt or _PE_report.txt file reports total reads or pairs, unique hits, mapping efficiency and cytosine counts. A compatibility header may show v0.25.1 for suite 3.1.0.",
          "outputBinding": {
            "glob": [
              "*_SE_report.txt",
              "*/*_SE_report.txt",
              "*_PE_report.txt",
              "*/*_PE_report.txt"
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Positional genome, explicit --single_end lists, FASTA, uBAM/BINSEQ, 5-Base, PBAT, non-directional, combined index, optional read exports, and backend tuning are available through the native help. This form checks ordinary FASTQ bisulfite libraries. The release defers SAM and CRAM alignment output.",
          "Additional spellings in this release's help are outside the checked task bindings: --add_barcode, --add_umi, --ambig_bam, --ambiguous, --bam, --combined_index, --combined_index_parallel, --combined_index_sequential, --combined_index_single_pass, --cram, --cram_ref, --dovetail, --fasta, --fastq, --five_base_baseq, --five_base_consensus, --five_base_consensus_from_bam, --five_base_deconvolution, --five_base_duplex, --five_base_index, --five_base_min_mapq, --five_base_umi_len, --five_base_umi_qname, --gzip, --icpc, --illumina_5base, --known-splicesite-infile, --local, --maxins, --minins, --mm2_maximum_length, --mm2_nanopore, --mm2_pacbio, --mm2_short_reads, --most_valid_alignments, --multicore, --no-spliced-alignment, --no_dovetail, --non_bs_mm, --non_directional, --nucleotide_coverage, --old_flag, --path_to_bowtie2, --path_to_hisat2, --path_to_minimap2, --path_to_rammap, --pbat, --phred33-quals, --phred64-quals, --prefix, --quiet, --rdg, --rfg, --rg_id, --rg_sample, --rg_tag, --sam, --sam-no-hd, --samtools_path, --score_min, --seedlen, --seedmms, --single_end, --skip, --slam, --strandID, --temp_dir, --unmapped, --upto, -D, -I, -R, -V, -X, -f, -h, -l, -n, -p, -q, -s, -u. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "genome"
              },
              {
                "input": "reads"
              },
              {
                "input": "r1"
              },
              {
                "input": "r2"
              },
              {
                "input": "bowtie2"
              },
              {
                "input": "hisat2"
              },
              {
                "input": "minimap2"
              },
              {
                "input": "rammap"
              },
              {
                "input": "subprocess"
              },
              {
                "input": "outdir"
              },
              {
                "input": "basename"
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
        "rules": [
          {
            "key": "bowtie2-without-hisat2",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "hisat2"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "bowtie2"
              },
              "value": true
            }
          },
          {
            "key": "bowtie2-without-minimap2",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "minimap2"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "bowtie2"
              },
              "value": true
            }
          },
          {
            "key": "bowtie2-without-rammap",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "rammap"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "bowtie2"
              },
              "value": true
            }
          },
          {
            "key": "hisat2-without-minimap2",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "minimap2"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "hisat2"
              },
              "value": true
            }
          },
          {
            "key": "hisat2-without-rammap",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "rammap"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "hisat2"
              },
              "value": true
            }
          },
          {
            "key": "minimap2-without-rammap",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "rammap"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "minimap2"
              },
              "value": true
            }
          },
          {
            "key": "r1-needs-r2",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "r2"
              }
            },
            "doc": "Paired input needs a synchronized first and second mate file.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "r1"
              }
            }
          },
          {
            "key": "r2-needs-r1",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "r1"
              }
            },
            "doc": "Paired input needs a synchronized first and second mate file.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "r2"
              }
            }
          },
          {
            "key": "subprocess-needs-rammap",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "rammap"
              },
              "value": true
            },
            "doc": "The external rammap path requires --rammap.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "subprocess"
              },
              "value": true
            }
          },
          {
            "key": "minimap2-single-end",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "r1"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "r2"
                    }
                  }
                }
              ]
            },
            "doc": "Ordinary bisulfite mapping with this backend requires single-end input.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "minimap2"
              },
              "value": true
            }
          },
          {
            "key": "rammap-single-end",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "r1"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "r2"
                    }
                  }
                }
              ]
            },
            "doc": "Ordinary bisulfite mapping with this backend requires single-end input.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "rammap"
              },
              "value": true
            }
          }
        ],
        "scenarios": [
          {
            "key": "single",
            "label": "Align single-end reads",
            "doc": "Use a prepared Bowtie 2 reference and unpaired FASTQ. The alignment report counts input reads and unique hits. The checked input has four unique hits from five reads.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "reads"
              },
              {
                "input": "basename"
              },
              {
                "input": "bowtie2"
              },
              {
                "input": "outdir"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a prepared Bowtie 2 reference and unpaired FASTQ. The alignment report counts input reads and unique hits. The checked input has four unique hits from five reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-bowtie2"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Select Bowtie 2 explicitly and name outputs in the pre-created out directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-bowtie2"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "bowtie2"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "basename"
                    },
                    "value": "sample"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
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
                          "op": "count",
                          "ref": {
                            "input": "reads"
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
                          "input": "r1"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "r2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hisat2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rammap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "subprocess"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "alignment-report"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          },
          {
            "key": "separate",
            "label": "Align several single-end libraries separately",
            "doc": "Use distinct read basenames, omit --basename, and keep one BAM and one SE report per file. In the example reads.fq has four mapped records and nohit.fq has none. A shared override would retain only the last sample.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use distinct read basenames, omit --basename, and keep one BAM and one SE report per file. In the example reads.fq has four mapped records and nohit.fq has none. A shared override would retain only the last sample.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-bowtie2"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq"
                      },
                      {
                        "class": "File",
                        "location": "nohit.fq"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-separate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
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
                          "op": "count",
                          "ref": {
                            "input": "reads"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 2
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "r1"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "r2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bowtie2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hisat2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rammap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "subprocess"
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
                          "input": "basename"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "alignment-report"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          },
          {
            "key": "paired",
            "label": "Align paired-end reads",
            "doc": "Read both synchronized mate files. Four read pairs give four uniquely aligned pairs in this fixture. The report denominator counts pairs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "r1"
              },
              {
                "input": "r2"
              },
              {
                "input": "basename"
              },
              {
                "input": "bowtie2"
              },
              {
                "input": "hisat2"
              },
              {
                "input": "outdir"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "r1"
              },
              {
                "input": "r2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read both synchronized mate files. Four read pairs give four uniquely aligned pairs in this fixture. The report denominator counts pairs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-bowtie2"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "R1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "r2"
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
                "key": "select-paired",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "r1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "r2"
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
                              "input": "reads"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "reads"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rammap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "subprocess"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "alignment-report"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          },
          {
            "key": "hisat",
            "label": "Align against a HISAT2 reference",
            "doc": "Use the HISAT2-prepared CT/GA indexes for a single-end library and an existing output directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "hisat2"
              },
              {
                "input": "genome"
              },
              {
                "input": "reads"
              },
              {
                "input": "basename"
              },
              {
                "input": "outdir"
              }
            ],
            "common": [
              {
                "input": "hisat2"
              },
              {
                "input": "genome"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the HISAT2-prepared CT/GA indexes for a single-end library and an existing output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "hisat2"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-hisat2"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "hisat2"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-hisat2"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "basename"
                    },
                    "value": "sample"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hisat",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "hisat2"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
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
                          "op": "count",
                          "ref": {
                            "input": "reads"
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
                          "input": "r1"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "r2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bowtie2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rammap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "subprocess"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "alignment-report"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          },
          {
            "key": "minimap",
            "label": "Align single-end reads with minimap2",
            "doc": "Supply minimap2-prepared indexes. This bisulfite mapping route rejects paired input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "minimap2"
              },
              {
                "input": "genome"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "minimap2"
              },
              {
                "input": "genome"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply minimap2-prepared indexes. This bisulfite mapping route rejects paired input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "minimap2"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-minimap2"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-minimap",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "minimap2"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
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
                          "op": "count",
                          "ref": {
                            "input": "reads"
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
                          "input": "r1"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "r2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bowtie2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hisat2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rammap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "subprocess"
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
                          "input": "basename"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "alignment-report"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          },
          {
            "key": "ram",
            "label": "Align single-end reads with in-process rammap",
            "doc": "Select the experimental rammap mapper and a minimap2-prepared genome. Read the backend identity in stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "rammap"
              },
              {
                "input": "genome"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "rammap"
              },
              {
                "input": "genome"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the experimental rammap mapper and a minimap2-prepared genome. Read the backend identity in stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "rammap"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-minimap2"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ram",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "rammap"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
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
                          "op": "count",
                          "ref": {
                            "input": "reads"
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
                          "input": "r1"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "r2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bowtie2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hisat2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "subprocess"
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
                          "input": "basename"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "alignment-report"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          },
          {
            "key": "ram-external",
            "label": "Align with the separate rammap binary",
            "doc": "Use this when the separately spawned rammap path is required. Inspect stderr for the chosen execution path.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "rammap"
              },
              {
                "input": "subprocess"
              },
              {
                "input": "genome"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "rammap"
              },
              {
                "input": "subprocess"
              },
              {
                "input": "genome"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use this when the separately spawned rammap path is required. Inspect stderr for the chosen execution path.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "rammap"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "subprocess"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-minimap2"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ram-external",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "rammap"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "subprocess"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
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
                          "op": "count",
                          "ref": {
                            "input": "reads"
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
                          "input": "r1"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "r2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bowtie2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hisat2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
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
                          "input": "basename"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "alignment-report"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for bismark align. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for bismark align. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "genome"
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
                              "input": "reads"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "reads"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "r1"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "r2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bowtie2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hisat2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rammap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "subprocess"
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
                          "input": "basename"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from bismark align. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from bismark align. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "genome"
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
                              "input": "reads"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "reads"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "r1"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "r2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bowtie2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hisat2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rammap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "subprocess"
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
                          "input": "basename"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          },
          {
            "key": "alignments",
            "label": "Aligned records",
            "doc": "BAM holds mapped fragments with Bismark tags including XM. Without a basename, names follow the read stem and backend. A named sample gives sample.bam for single-end and sample_pe.bam for paired-end.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
            ]
          },
          {
            "key": "alignment-report",
            "label": "Alignment and cytosine counts",
            "doc": "The _SE_report.txt or _PE_report.txt file reports total reads or pairs, unique hits, mapping efficiency and cytosine counts. A compatibility header may show v0.25.1 for suite 3.1.0.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/dispatch-02/align-help/stdout.txt"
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
      "id": "#prepare",
      "class": "CommandLineTool",
      "label": "Prepare bisulfite reference indexes",
      "doc": "Build a matching reference once and retain the original FASTA together with the entire Bisulfite_Genome directory. The multicall spelling is taf-bismark bismark prepare. The direct executable and the two-word multicall spelling are distinct argv routes. Keep the bismark prefix before the short subcommand.",
      "baseCommand": [
        "taf-bismark",
        "bismark_genome_preparation"
      ],
      "inputs": [
        {
          "id": "genome",
          "label": "Reference FASTA directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 70,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Convert the reference and build a matched index in place.\nValue: A writable directory with original .fa/.fasta reference files.\nIf omitted: Preparation requires this directory.\nConditions: Use a fresh working copy. For a staged CWL directory the runner must provide a writable mapping. The launcher's working directory and all named paths must be visible to the container. A read-only staged input cannot receive new siblings. Provide a writable working copy.\nExample: Use genome-work in the indicated task."
        },
        {
          "id": "bowtie2",
          "label": "Bowtie 2",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--bowtie2"
          },
          "doc": "Purpose: Build bisulfite indexes for Bowtie 2.\nValue: A switch taking no following value.\nIf omitted: Bowtie 2 is the default when all backend switches are omitted.\nConditions: Use the Bowtie 2 index family.\nExample: Enable --bowtie2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bowtie2"
          }
        },
        {
          "id": "hisat2",
          "label": "HISAT2",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--hisat2"
          },
          "doc": "Purpose: Build bisulfite indexes for HISAT2.\nValue: A switch taking no following value.\nIf omitted: Bowtie 2 is the default when all backend switches are omitted.\nConditions: Use the HISAT2 index family.\nExample: Enable --hisat2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hisat2"
          }
        },
        {
          "id": "minimap2",
          "label": "Minimap2",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--minimap2"
          },
          "doc": "Purpose: Build bisulfite indexes for minimap2.\nValue: A switch taking no following value.\nIf omitted: Bowtie 2 is the default when all backend switches are omitted.\nConditions: Use the minimap2 index family. Ordinary bisulfite alignment with this backend accepts single-end reads.\nExample: Enable --minimap2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--minimap2"
          }
        },
        {
          "id": "composition",
          "label": "Reference base frequencies",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--genomic_composition"
          },
          "doc": "Purpose: Also calculate reference mono- and dinucleotide frequencies.\nValue: A switch taking no following value.\nIf omitted: Preparation does not request this table.\nConditions: Writes genomic_nucleotide_frequencies.txt in the input directory.\nExample: Enable --genomic_composition.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genomic_composition"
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
            "position": 50,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for bismark_genome_preparation.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 60,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from bismark_genome_preparation.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_indexes",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Prepared reference on disk",
          "doc": "Within the supplied directory, Bisulfite_Genome contains CT_conversion and GA_conversion with converted FASTA and matching .bt2/.bt2l, .ht2/.ht2l or .mmi files. Preserve that tree with the original reference. A directory staged outside the CWL job requires separate retrieval.",
          "outputBinding": {
            "glob": [
              "Bisulfite_Genome",
              "*/Bisulfite_Genome"
            ]
          }
        },
        {
          "id": "out_frequency_table",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Optional reference composition",
          "doc": "With --genomic_composition look in the supplied genome directory for genomic_nucleotide_frequencies.txt.",
          "outputBinding": {
            "glob": [
              "genomic_nucleotide_frequencies.txt",
              "*/genomic_nucleotide_frequencies.txt"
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --combined_genome, --large-index, --man, --parallel, --path_to_aligner, --single_fasta, --slam, --verbose, -V, -h. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "genome"
              },
              {
                "input": "bowtie2"
              },
              {
                "input": "hisat2"
              },
              {
                "input": "minimap2"
              },
              {
                "input": "composition"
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
        "rules": [
          {
            "key": "bowtie2-without-hisat2",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "hisat2"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "bowtie2"
              },
              "value": true
            }
          },
          {
            "key": "bowtie2-without-minimap2",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "minimap2"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "bowtie2"
              },
              "value": true
            }
          },
          {
            "key": "hisat2-without-minimap2",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "minimap2"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "hisat2"
              },
              "value": true
            }
          }
        ],
        "scenarios": [
          {
            "key": "bowtie",
            "label": "Build a Bowtie 2 reference",
            "doc": "Prepare both converted strands for the default mapper in a writable copy of your reference directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "bowtie2"
              },
              {
                "input": "composition"
              }
            ],
            "common": [
              {
                "input": "genome"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare both converted strands for the default mapper in a writable copy of your reference directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-work"
                    }
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-work"
                    }
                  },
                  {
                    "ref": {
                      "input": "bowtie2"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bowtie",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hisat2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "indexes",
              "frequency-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ]
          },
          {
            "key": "hisat",
            "label": "Build a HISAT2 reference",
            "doc": "Generate the HISAT2 index families for the converted strands.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "hisat2"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "hisat2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Generate the HISAT2 index families for the converted strands.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-work"
                    }
                  },
                  {
                    "ref": {
                      "input": "hisat2"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hisat",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "hisat2"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bowtie2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "composition"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "indexes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ]
          },
          {
            "key": "minimap",
            "label": "Build a reference for minimap2 or rammap",
            "doc": "Generate both converted FASTAs and their .mmi indexes. Use this same preparation for either rammap backend.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "minimap2"
              },
              {
                "input": "composition"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "minimap2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Generate both converted FASTAs and their .mmi indexes. Use this same preparation for either rammap backend.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-work"
                    }
                  },
                  {
                    "ref": {
                      "input": "minimap2"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-work"
                    }
                  },
                  {
                    "ref": {
                      "input": "minimap2"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "composition"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-minimap",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "minimap2"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bowtie2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hisat2"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "indexes",
              "frequency-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for bismark_genome_preparation. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for bismark_genome_preparation. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "genome"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bowtie2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hisat2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "composition"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from bismark_genome_preparation. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from bismark_genome_preparation. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "genome"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bowtie2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hisat2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "minimap2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "composition"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ]
          },
          {
            "key": "indexes",
            "label": "Prepared reference on disk",
            "doc": "Within the supplied directory, Bisulfite_Genome contains CT_conversion and GA_conversion with converted FASTA and matching .bt2/.bt2l, .ht2/.ht2l or .mmi files. Preserve that tree with the original reference. A directory staged outside the CWL job requires separate retrieval.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ]
          },
          {
            "key": "frequency-table",
            "label": "Optional reference composition",
            "doc": "With --genomic_composition look in the supplied genome directory for genomic_nucleotide_frequencies.txt.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_genome_preparation-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "composition"
              },
              "value": true
            }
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
      "id": "#dedup",
      "class": "CommandLineTool",
      "label": "Remove duplicate Bismark alignments",
      "doc": "Deduplicate by mapped positions and strand. Paired mode uses both fragment ends. A positional duplicate can represent a biological molecule, so interpret removal with the library preparation in mind. The multicall spelling is taf-bismark bismark dedup. The direct executable and the two-word multicall spelling are distinct argv routes. Keep the bismark prefix before the short subcommand.",
      "baseCommand": [
        "taf-bismark",
        "deduplicate_bismark"
      ],
      "inputs": [
        {
          "id": "bams",
          "label": "Input alignments",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 80,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Identify duplicate alignments.\nValue: One or more Bismark BAM or SAM inputs; CRAM requires a matching reference in processing order.\nIf omitted: A named data job requires one or more input files.\nConditions: Use distinct stems in a shared output directory. For paired data keep mates adjacent and in the original read order.\nExample: Use [\"sample.bam\"] in the indicated task."
        },
        {
          "id": "single",
          "label": "Single-end layout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--single"
          },
          "doc": "Purpose: Process individual alignments.\nValue: A switch taking no following value.\nIf omitted: Inspect the Bismark header for library layout unless the other explicit mode is selected.\nConditions: Use the switch matching the alignment layout. Keep paired records together in read-name order.\nExample: Enable --single.",
          "taffish:cli": {
            "origin": "local",
            "long": "--single",
            "short": "-s"
          }
        },
        {
          "id": "paired",
          "label": "Paired-end layout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--paired"
          },
          "doc": "Purpose: Process the two mates as a unit.\nValue: A switch taking no following value.\nIf omitted: Inspect the Bismark header for library layout unless the other explicit mode is selected.\nConditions: Use the switch matching the alignment layout. Keep paired records together in read-name order.\nExample: Enable --paired.",
          "taffish:cli": {
            "origin": "local",
            "long": "--paired",
            "short": "-p"
          }
        },
        {
          "id": "outdir",
          "label": "Destination directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 70,
            "prefix": "--output_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the parent directory for the named products.\nValue: A writable directory path visible to the launched process.\nIf omitted: Use the current working directory.\nConditions: The program creates the directory if missing.\nExample: Use out in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_dir"
          }
        },
        {
          "id": "multiple",
          "label": "Combine files before deduplication",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--multiple"
          },
          "doc": "Purpose: Combine positional inputs into one deduplication set.\nValue: A switch taking no following value.\nIf omitted: Process each input independently.\nConditions: Combine lanes from one biological sample; mixing samples can remove real observations.\nExample: Enable --multiple.",
          "taffish:cli": {
            "origin": "local",
            "long": "--multiple"
          }
        },
        {
          "id": "sam",
          "label": "Write text SAM",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--sam"
          },
          "doc": "Purpose: Write the deduplicated alignments as SAM.\nValue: A switch taking no following value.\nIf omitted: Write BAM by default.\nConditions: The report remains text.\nExample: Enable --sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sam"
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
            "position": 50,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for deduplicate_bismark.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 60,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from deduplicate_bismark.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_deduplicated",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Deduplicated alignments",
          "doc": "Read <stem>.deduplicated.bam or .sam in the output directory. Combined inputs use <stem>.multiple.deduplicated.*. Within-file coordinate duplicates with different names can still be removed.",
          "outputBinding": {
            "glob": [
              "*.deduplicated.bam",
              "*/*.deduplicated.bam",
              "*.deduplicated.sam",
              "*/*.deduplicated.sam"
            ]
          }
        },
        {
          "id": "out_dedup_counts",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Deduplication report",
          "doc": "Read totals, positions with duplicates, removed count and survivors in the deduplication_report.txt file. The single- and paired-end fixtures each remove one of four.",
          "outputBinding": {
            "glob": [
              "*deduplication_report.txt",
              "*/*deduplication_report.txt"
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --bam, --barcode, --bclconvert, --cram_ref, --outfile, --parallel, --representative, --samtools_path, -V, -h, -o. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "bams"
              },
              {
                "input": "single"
              },
              {
                "input": "paired"
              },
              {
                "input": "outdir"
              },
              {
                "input": "multiple"
              },
              {
                "input": "sam"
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
        "rules": [
          {
            "key": "single-without-paired",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "paired"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "single"
              },
              "value": true
            }
          }
        ],
        "scenarios": [
          {
            "key": "single",
            "label": "Deduplicate single-end data",
            "doc": "Supply the Bismark single-end alignment. Use the named output locations in the result cards.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "single"
              },
              {
                "input": "bams"
              }
            ],
            "common": [
              {
                "input": "single"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the Bismark single-end alignment. Use the named output locations in the result cards.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "single"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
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
                          "input": "multiple"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "sam"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "deduplicated",
              "dedup-counts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
            ]
          },
          {
            "key": "paired",
            "label": "Deduplicate paired-end data",
            "doc": "Supply the Bismark paired alignment with adjacent mates. Reports count pairs in paired mode.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "paired"
              },
              {
                "input": "bams"
              }
            ],
            "common": [
              {
                "input": "paired"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the Bismark paired alignment with adjacent mates. Reports count pairs in paired mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "paired_pe.bam"
                      }
                    ]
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
                      "op": "eq",
                      "ref": {
                        "input": "paired"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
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
                          "input": "multiple"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "sam"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "deduplicated",
              "dedup-counts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
            ]
          },
          {
            "key": "combine",
            "label": "Deduplicate lanes as one sample",
            "doc": "Supply alignments from the same sample in lane order. The output stem follows the first input and includes .multiple.deduplicated.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "single"
              },
              {
                "input": "multiple"
              },
              {
                "input": "bams"
              },
              {
                "input": "outdir"
              },
              {
                "input": "sam"
              }
            ],
            "common": [
              {
                "input": "single"
              },
              {
                "input": "multiple"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply alignments from the same sample in lane order. The output stem follows the first input and includes .multiple.deduplicated.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "multiple"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      },
                      {
                        "class": "File",
                        "location": "lane2.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "multiple"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sam"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      },
                      {
                        "class": "File",
                        "location": "lane2.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-combine",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "single"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "multiple"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "bams"
                      },
                      "min": 2
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "deduplicated",
              "dedup-counts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for deduplicate_bismark. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for deduplicate_bismark. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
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
                          "input": "multiple"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "sam"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from deduplicate_bismark. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from deduplicate_bismark. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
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
                          "input": "multiple"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "sam"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
            ]
          },
          {
            "key": "deduplicated",
            "label": "Deduplicated alignments",
            "doc": "Read <stem>.deduplicated.bam or .sam in the output directory. Combined inputs use <stem>.multiple.deduplicated.*. Within-file coordinate duplicates with different names can still be removed.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
            ]
          },
          {
            "key": "dedup-counts",
            "label": "Deduplication report",
            "doc": "Read totals, positions with duplicates, removed count and survivors in the deduplication_report.txt file. The single- and paired-end fixtures each remove one of four.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/deduplicate_bismark-help/stdout.txt"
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
      "id": "#extract",
      "class": "CommandLineTool",
      "label": "Extract per-cytosine methylation calls",
      "doc": "Read Bismark XM and strand tags. By default mates share an overlap filter in paired mode. Context files hold individual methylation observations; optional bedGraph aggregates them per reference position. The multicall spelling is taf-bismark bismark extract. The direct executable and the two-word multicall spelling are distinct argv routes. Keep the bismark prefix before the short subcommand.",
      "baseCommand": [
        "taf-bismark",
        "bismark_methylation_extractor"
      ],
      "inputs": [
        {
          "id": "bams",
          "label": "Input alignments",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 110,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read alignments with Bismark methylation and strand tags.\nValue: One or more Bismark BAM files in processing order.\nIf omitted: A named data job requires one or more input files.\nConditions: Use distinct stems in a shared output directory. For paired data keep mates adjacent and in the original read order.\nExample: Use [\"sample.bam\"] in the indicated task."
        },
        {
          "id": "single",
          "label": "Single-end layout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--single-end"
          },
          "doc": "Purpose: Read each record independently.\nValue: A switch taking no following value.\nIf omitted: Inspect the Bismark header for library layout unless the other explicit mode is selected.\nConditions: Use the switch matching the alignment layout. Keep paired records together in read-name order.\nExample: Enable --single-end.",
          "taffish:cli": {
            "origin": "local",
            "long": "--single-end",
            "short": "-s"
          }
        },
        {
          "id": "paired",
          "label": "Paired-end layout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--paired-end"
          },
          "doc": "Purpose: Combine the paired layout and apply the default overlap handling.\nValue: A switch taking no following value.\nIf omitted: Inspect the Bismark header for library layout unless the other explicit mode is selected.\nConditions: Use the switch matching the alignment layout. Keep paired records together in read-name order.\nExample: Enable --paired-end.",
          "taffish:cli": {
            "origin": "local",
            "long": "--paired-end",
            "short": "-p"
          }
        },
        {
          "id": "outdir",
          "label": "Destination directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 100,
            "prefix": "--output_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the parent directory for the named products.\nValue: A writable directory path visible to the launched process.\nIf omitted: Use the current working directory.\nConditions: Use a writable analysis directory.\nExample: Use out in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_dir"
          }
        },
        {
          "id": "comprehensive",
          "label": "Combine strands by context",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--comprehensive"
          },
          "doc": "Purpose: Emit pooled CpG, CHG and CHH call files across strands.\nValue: A switch taking no following value.\nIf omitted: Keep strand-specific call sets.\nConditions: The outputs still distinguish genomic coordinates and methylation status.\nExample: Enable --comprehensive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--comprehensive"
          }
        },
        {
          "id": "tracks",
          "label": "Generate position tracks",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--bedGraph"
          },
          "doc": "Purpose: Aggregate extractor calls into a bedGraph and a counts file.\nValue: A switch taking no following value.\nIf omitted: Generate individual calls and reports without this downstream track request.\nConditions: Default track aggregation uses CpG calls.\nExample: Enable --bedGraph.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bedGraph"
          }
        },
        {
          "id": "overlap",
          "label": "Count both mates in the overlap",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--include_overlap"
          },
          "doc": "Purpose: Retain R2 calls across bases already covered by R1.\nValue: A switch taking no following value.\nIf omitted: Paired extraction suppresses overlapping R2 calls by default.\nConditions: Use paired-end data and understand the extra weight for bases covered by both mates.\nExample: Enable --include_overlap.",
          "taffish:cli": {
            "origin": "local",
            "long": "--include_overlap"
          }
        },
        {
          "id": "yacht",
          "label": "Write yacht calls for NOMe filtering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--yacht"
          },
          "doc": "Purpose: Extract a single all-context call table with read segment metadata.\nValue: A switch taking no following value.\nIf omitted: Produce ordinary extractor call tables.\nConditions: The yacht form requires single-end alignments and excludes M-bias-only and paired-end mode.\nExample: Enable --yacht.",
          "taffish:cli": {
            "origin": "local",
            "long": "--yacht"
          }
        },
        {
          "id": "mbias",
          "label": "Report cycle-dependent methylation only",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--mbias_only"
          },
          "doc": "Purpose: Produce the M-bias summary without per-position call files.\nValue: A switch taking no following value.\nIf omitted: Produce normal extraction outputs.\nConditions: Incompatible with requests for bedGraph or genome-wide cytosine output.\nExample: Enable --mbias_only.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mbias_only"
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
            "position": 80,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for bismark_methylation_extractor.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 90,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from bismark_methylation_extractor.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_calls",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Individual cytosine calls",
          "doc": "Per-context .txt tables contain read ID, call sign, chromosome, 1-based cytosine position and context call. --comprehensive pools strand-specific files. --mbias_only suppresses the call files.",
          "outputBinding": {
            "glob": [
              "CpG*.txt",
              "*/CpG*.txt",
              "CHG*.txt",
              "*/CHG*.txt",
              "CHH*.txt",
              "*/CHH*.txt"
            ]
          }
        },
        {
          "id": "out_yacht_calls",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Yacht table",
          "doc": "With --yacht read the any_C_context_* per-read table. It includes read boundaries and orientation for NOMe_filtering.",
          "outputBinding": {
            "glob": [
              "any_C_context*.txt",
              "*/any_C_context*.txt",
              "any_C_context*.txt.gz",
              "*/any_C_context*.txt.gz"
            ]
          }
        },
        {
          "id": "out_extract_qc",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Extraction reports",
          "doc": "Read methylation counts in *_splitting_report.txt and per-cycle methylation in *.M-bias.txt when produced.",
          "outputBinding": {
            "glob": [
              "*_splitting_report.txt",
              "*/*_splitting_report.txt",
              "*.M-bias.txt",
              "*/*.M-bias.txt"
            ]
          }
        },
        {
          "id": "out_tracks",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Position-level methylation",
          "doc": "With --bedGraph, read the gzipped four-column, 0-based half-open track and six-column, 1-based inclusive coverage table. The percent is 100 times methylated calls divided by all calls at the position.",
          "outputBinding": {
            "glob": [
              "*.bedGraph.gz",
              "*/*.bedGraph.gz",
              "*.bismark.cov.gz",
              "*/*.bismark.cov.gz"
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --CX, --ample_memory, --buffer_size, --counts, --cutoff, --cytosine_report, --fasta, --gazillion, --genome_folder, --gzip, --ignore, --ignore_3prime, --ignore_3prime_r2, --ignore_r2, --mbias_off, --merge_non_CpG, --no_header, --no_overlap, --parallel, --quiet, --remove_spaces, --report, --samtools_path, --split_by_chromosome, --ucsc, --verbose, --zero_based, -V, -g, -h, -o, -q. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "bams"
              },
              {
                "input": "single"
              },
              {
                "input": "paired"
              },
              {
                "input": "outdir"
              },
              {
                "input": "comprehensive"
              },
              {
                "input": "tracks"
              },
              {
                "input": "overlap"
              },
              {
                "input": "yacht"
              },
              {
                "input": "mbias"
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
        "rules": [
          {
            "key": "single-without-paired",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "paired"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "single"
              },
              "value": true
            }
          },
          {
            "key": "mbias-without-tracks",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "tracks"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "mbias"
              },
              "value": true
            }
          },
          {
            "key": "yacht-without-paired",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "paired"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "yacht"
              },
              "value": true
            }
          },
          {
            "key": "mbias-without-yacht",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "yacht"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "mbias"
              },
              "value": true
            }
          }
        ],
        "scenarios": [
          {
            "key": "single",
            "label": "Extract calls from single-end data",
            "doc": "Supply the Bismark single-end alignment. Use the named output locations in the result cards.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "single"
              },
              {
                "input": "bams"
              },
              {
                "input": "comprehensive"
              },
              {
                "input": "outdir"
              },
              {
                "input": "tracks"
              }
            ],
            "common": [
              {
                "input": "single"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the Bismark single-end alignment. Use the named output locations in the result cards.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "comprehensive"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tracks"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "out"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "single"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "overlap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "yacht"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "mbias"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "calls",
              "extract-qc",
              "tracks"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ]
          },
          {
            "key": "paired",
            "label": "Extract calls from paired-end data",
            "doc": "Supply the Bismark paired alignment with adjacent mates. Reports count pairs in paired mode.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "paired"
              },
              {
                "input": "bams"
              },
              {
                "input": "comprehensive"
              },
              {
                "input": "outdir"
              },
              {
                "input": "tracks"
              }
            ],
            "common": [
              {
                "input": "paired"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the Bismark paired alignment with adjacent mates. Reports count pairs in paired mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "paired_pe.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "paired_pe.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "comprehensive"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tracks"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "out"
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
                      "op": "eq",
                      "ref": {
                        "input": "paired"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "overlap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "yacht"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "mbias"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "calls",
              "extract-qc",
              "tracks"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ]
          },
          {
            "key": "overlap",
            "label": "Count both observations at overlapping paired bases",
            "doc": "For two 12-base mates overlapping by six bases, this option retains all 24 fixture observations; normal paired extraction counts 18. Select this form only when both overlapping measurements are intended.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "paired"
              },
              {
                "input": "overlap"
              },
              {
                "input": "comprehensive"
              },
              {
                "input": "bams"
              }
            ],
            "common": [
              {
                "input": "paired"
              },
              {
                "input": "overlap"
              },
              {
                "input": "comprehensive"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For two 12-base mates overlapping by six bases, this option retains all 24 fixture observations; normal paired extraction counts 18. Select this form only when both overlapping measurements are intended.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "comprehensive"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "overlap.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-overlap",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "paired"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "overlap"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "comprehensive"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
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
                          "input": "tracks"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "yacht"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "mbias"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "calls",
              "extract-qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ]
          },
          {
            "key": "yacht",
            "label": "Generate per-read input for NOMe filtering",
            "doc": "Supply a single-end Bismark alignment. Use the any_C_context table with chromosome, position, read start, end and orientation for the standalone NOMe filter.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "single"
              },
              {
                "input": "yacht"
              },
              {
                "input": "bams"
              }
            ],
            "common": [
              {
                "input": "single"
              },
              {
                "input": "yacht"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a single-end Bismark alignment. Use the any_C_context table with chromosome, position, read start, end and orientation for the standalone NOMe filter.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "yacht"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-yacht",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "single"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "yacht"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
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
                          "input": "comprehensive"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tracks"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "overlap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "mbias"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "yacht-calls",
              "extract-qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ]
          },
          {
            "key": "cycle-bias",
            "label": "Inspect methylation by read cycle",
            "doc": "Use --mbias_only with the matching alignment layout to inspect read-cycle bias. Look for the M-bias and splitting reports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "single"
              },
              {
                "input": "mbias"
              },
              {
                "input": "bams"
              }
            ],
            "common": [
              {
                "input": "single"
              },
              {
                "input": "mbias"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --mbias_only with the matching alignment layout to inspect read-cycle bias. Look for the M-bias and splitting reports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "mbias"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cycle-bias",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "single"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mbias"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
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
                          "input": "comprehensive"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tracks"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "overlap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "yacht"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "extract-qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for bismark_methylation_extractor. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for bismark_methylation_extractor. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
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
                          "input": "comprehensive"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tracks"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "overlap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "yacht"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "mbias"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from bismark_methylation_extractor. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from bismark_methylation_extractor. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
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
                          "input": "comprehensive"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tracks"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "overlap"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "yacht"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "mbias"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ]
          },
          {
            "key": "calls",
            "label": "Individual cytosine calls",
            "doc": "Per-context .txt tables contain read ID, call sign, chromosome, 1-based cytosine position and context call. --comprehensive pools strand-specific files. --mbias_only suppresses the call files.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "yacht"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "mbias"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "yacht-calls",
            "label": "Yacht table",
            "doc": "With --yacht read the any_C_context_* per-read table. It includes read boundaries and orientation for NOMe_filtering.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "yacht"
              },
              "value": true
            }
          },
          {
            "key": "extract-qc",
            "label": "Extraction reports",
            "doc": "Read methylation counts in *_splitting_report.txt and per-cycle methylation in *.M-bias.txt when produced.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ]
          },
          {
            "key": "tracks",
            "label": "Position-level methylation",
            "doc": "With --bedGraph, read the gzipped four-column, 0-based half-open track and six-column, 1-based inclusive coverage table. The percent is 100 times methylated calls divided by all calls at the position.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark_methylation_extractor-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "tracks"
              },
              "value": true
            }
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
      "id": "#bedgraph",
      "class": "CommandLineTool",
      "label": "Aggregate extractor calls into genomic tracks",
      "doc": "Use individual extractor call files as input. The default selects basenames starting with CpG. Use all-context mode when including CHG or CHH calls. The multicall spelling is taf-bismark bismark bedgraph. The direct executable and the two-word multicall spelling are distinct argv routes. Keep the bismark prefix before the short subcommand.",
      "baseCommand": [
        "taf-bismark",
        "bismark2bedGraph"
      ],
      "inputs": [
        {
          "id": "calls",
          "label": "Extractor call files",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 80,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Accumulate per-read calls by genomic position.\nValue: One or more extractor .txt or .txt.gz files. The header line precedes the calls.\nIf omitted: At least one matching call file is needed.\nConditions: For headerless text use the native --no_header option; otherwise the first line is skipped.\nExample: Use [\"CpG_demo.txt\"] in the indicated task."
        },
        {
          "id": "output",
          "label": "Track filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 50,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the gzipped bedGraph and derive the coverage filename.\nValue: A filename without path separators, such as track.bedGraph.\nIf omitted: Required for conversion.\nConditions: Set the destination directory with --dir. Reusing a name may replace existing files.\nExample: Use track.bedGraph in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "outdir",
          "label": "Destination directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 70,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the parent directory for the named products.\nValue: A writable directory path visible to the launched process.\nIf omitted: Use the current working directory.\nConditions: A missing output directory is created.\nExample: Use tracks in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir"
          }
        },
        {
          "id": "cx",
          "label": "Include all contexts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--CX"
          },
          "doc": "Purpose: Aggregate all supplied CpG, CHG and CHH call files.\nValue: A switch taking no following value.\nIf omitted: Only files with CpG at the start of their basename are used.\nConditions: Include the appropriate context-specific files.\nExample: Enable --CX.",
          "taffish:cli": {
            "origin": "local",
            "long": "--CX"
          }
        },
        {
          "id": "zero",
          "label": "Also write a half-open coverage table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--zero_based"
          },
          "doc": "Purpose: Add a plain-text zero-based coverage file containing the counts.\nValue: A switch taking no following value.\nIf omitted: The standard bedGraph is always half-open and the standard coverage file uses one-based positions.\nConditions: With track.bedGraph the additional file is track.bedGraph.gz.bismark.zero.cov.\nExample: Enable --zero_based.",
          "taffish:cli": {
            "origin": "local",
            "long": "--zero_based"
          }
        },
        {
          "id": "cutoff",
          "label": "Minimum observations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--cutoff"
          },
          "doc": "Purpose: Keep locations with sufficient total methylated plus unmethylated observations.\nValue: Positive integer count of calls at one position. The release rejects an explicit zero or negative cutoff.\nIf omitted: Use a minimum of one.\nConditions: A larger value can remove sites from the track.\nExample: Use 1 in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cutoff"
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
            "position": 30,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for bismark2bedGraph.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 40,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from bismark2bedGraph.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_bedgraph",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Methylation percentage track",
          "doc": "The named .gz track holds chromosome, 0-based start, exclusive end and percentage. A .bedGraph output acquires .gz. A nonstandard name still gains .gz.",
          "outputBinding": {
            "glob": [
              "*.bedGraph.gz",
              "*/*.bedGraph.gz"
            ]
          }
        },
        {
          "id": "out_coverage",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Per-site read counts",
          "doc": "The standard .bismark.cov.gz table has chromosome, identical 1-based endpoints, percent, methylated count and unmethylated count. --zero_based adds a plain half-open counts file, including .bedGraph.gz in its name for the example.",
          "outputBinding": {
            "glob": [
              "*.bismark.cov.gz",
              "*/*.bismark.cov.gz",
              "*.bismark.zero.cov",
              "*/*.bismark.zero.cov"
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --ample_memory, --buffer_size, --counts, --gazillion, --man, --no_header, --remove_spaces, --ucsc, -V, -h. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "calls"
              },
              {
                "input": "output"
              },
              {
                "input": "outdir"
              },
              {
                "input": "cx"
              },
              {
                "input": "zero"
              },
              {
                "input": "cutoff"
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
        "rules": [
          {
            "key": "cutoff-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "cutoff"
              },
              "value": 1
            },
            "doc": "Keep the supplied number inside the release's accepted range.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "cutoff"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "cpg",
            "label": "Aggregate CpG calls",
            "doc": "Use a CpG-prefixed file with a version header. At coordinate 2, one methylated and two unmethylated calls yield 33.3333% at bedGraph interval [1,2).",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "calls"
              },
              {
                "input": "cutoff"
              },
              {
                "input": "outdir"
              },
              {
                "input": "zero"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "calls"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a CpG-prefixed file with a version header. At coordinate 2, one methylated and two unmethylated calls yield 33.3333% at bedGraph interval [1,2).",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "track.bedGraph"
                  },
                  {
                    "ref": {
                      "input": "calls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "CpG_demo.txt"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cpg",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "calls"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "calls"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cx"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bedgraph",
              "coverage"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
            ]
          },
          {
            "key": "zero-counts",
            "label": "Add a zero-based coverage file",
            "doc": "Generate the standard products and the additional uncompressed, zero-based counts table in tracks.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "calls"
              },
              {
                "input": "outdir"
              },
              {
                "input": "zero"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "calls"
              },
              {
                "input": "outdir"
              },
              {
                "input": "zero"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Generate the standard products and the additional uncompressed, zero-based counts table in tracks.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "track.bedGraph"
                  },
                  {
                    "ref": {
                      "input": "calls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "CpG_demo.txt"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "tracks"
                  },
                  {
                    "ref": {
                      "input": "zero"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-zero-counts",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "calls"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "calls"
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
                      "op": "eq",
                      "ref": {
                        "input": "zero"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cx"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cutoff"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bedgraph",
              "coverage"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
            ]
          },
          {
            "key": "contexts",
            "label": "Aggregate all cytosine contexts",
            "doc": "Supply the CpG and CHH context files. The fixture includes an unmethylated CHH call at site 12.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cx"
              },
              {
                "input": "output"
              },
              {
                "input": "calls"
              },
              {
                "input": "cutoff"
              }
            ],
            "common": [
              {
                "input": "cx"
              },
              {
                "input": "output"
              },
              {
                "input": "calls"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the CpG and CHH context files. The fixture includes an unmethylated CHH call at site 12.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cx"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "contexts.bedGraph"
                  },
                  {
                    "ref": {
                      "input": "calls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "CpG_demo.txt"
                      },
                      {
                        "class": "File",
                        "location": "CHH_demo.txt"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cx"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "contexts.bedGraph"
                  },
                  {
                    "ref": {
                      "input": "cutoff"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "calls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "CpG_demo.txt"
                      },
                      {
                        "class": "File",
                        "location": "CHH_demo.txt"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-contexts",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cx"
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "calls"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "calls"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "zero"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bedgraph",
              "coverage"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for bismark2bedGraph. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for bismark2bedGraph. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "calls"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "calls"
                          },
                          "max": 0
                        }
                      ]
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
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cx"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "zero"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cutoff"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from bismark2bedGraph. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from bismark2bedGraph. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "calls"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "calls"
                          },
                          "max": 0
                        }
                      ]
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
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cx"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "zero"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cutoff"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
            ]
          },
          {
            "key": "bedgraph",
            "label": "Methylation percentage track",
            "doc": "The named .gz track holds chromosome, 0-based start, exclusive end and percentage. A .bedGraph output acquires .gz. A nonstandard name still gains .gz.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
            ]
          },
          {
            "key": "coverage",
            "label": "Per-site read counts",
            "doc": "The standard .bismark.cov.gz table has chromosome, identical 1-based endpoints, percent, methylated count and unmethylated count. --zero_based adds a plain half-open counts file, including .bedGraph.gz in its name for the example.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2bedGraph-help/stdout.txt"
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
      "id": "#cov2cyt",
      "class": "CommandLineTool",
      "label": "Generate genome-wide cytosine reports",
      "doc": "Use a six-column, 1-based Bismark coverage table and the original genome. The table holds counts for covered sites. The default report also lists uncovered CpG strand positions. The multicall spelling is taf-bismark bismark cov2cyt. The direct executable and the two-word multicall spelling are distinct argv routes. Keep the bismark prefix before the short subcommand.",
      "baseCommand": [
        "taf-bismark",
        "coverage2cytosine"
      ],
      "inputs": [
        {
          "id": "genome",
          "label": "Reference genome",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 60,
            "prefix": "--genome_folder",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Match cytosine calls against the reference sequence and chromosome names.\nValue: A directory containing the same reference chromosomes and names used for the data.\nIf omitted: The task requires a reference directory.\nConditions: Supply a visible directory, preserving reference FASTA filenames and contig names.\nExample: Use short in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome_folder",
            "short": "-g"
          }
        },
        {
          "id": "cov",
          "label": "Coverage table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the methylated and unmethylated counts by one-based position.\nValue: One tab-delimited six-column .bismark.cov or .bismark.cov.gz.\nIf omitted: A data run requires this file.\nConditions: Do not supply the half-open bedGraph or the optional zero-based counts file.\nExample: Use example.bismark.cov in the indicated task."
        },
        {
          "id": "output",
          "label": "Report stem",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 70,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the filename stem of the report and context summary.\nValue: A distinct stem such as sites.\nIf omitted: A data run requires a stem.\nConditions: Use a separate output directory for different samples.\nExample: Use sites in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "outdir",
          "label": "Destination directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 90,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the parent directory for the named products.\nValue: A writable directory path visible to the launched process.\nIf omitted: Use the current working directory.\nConditions: Use a writable destination for all products.\nExample: Use out in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir"
          }
        },
        {
          "id": "cx",
          "label": "Report every cytosine context",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--CX_context"
          },
          "doc": "Purpose: Include CHG and CHH positions alongside CpG.\nValue: A switch taking no following value.\nIf omitted: Report CpG strand positions.\nConditions: Choose the context appropriate to the input coverage.\nExample: Enable --CX_context.",
          "taffish:cli": {
            "origin": "local",
            "long": "--CX_context"
          }
        },
        {
          "id": "zero",
          "label": "Report zero-based positions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--zero_based"
          },
          "doc": "Purpose: Subtract one from the one-based single-position report coordinate.\nValue: A switch taking no following value.\nIf omitted: Report positions using one-based numbering.\nConditions: The input coverage remains one-based in both modes.\nExample: Enable --zero_based.",
          "taffish:cli": {
            "origin": "local",
            "long": "--zero_based"
          }
        },
        {
          "id": "threshold",
          "label": "Minimum site coverage",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--coverage_threshold"
          },
          "doc": "Purpose: Write positions at or above the selected total coverage.\nValue: A positive integer number of observations when supplied.\nIf omitted: The native omitted default is zero and includes uncovered context positions.\nConditions: Explicit zero fails validation in this release; omit the option to include uncovered sites.\nExample: Use 1 in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--coverage_threshold"
          }
        },
        {
          "id": "merge",
          "label": "Pool complementary CpG positions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--merge_CpGs"
          },
          "doc": "Purpose: Also combine strand evidence for CpG dinucleotides.\nValue: A switch taking no following value.\nIf omitted: Keep the normal strand-specific report.\nConditions: Use CpG-only context for pooled CpG evidence.\nExample: Enable --merge_CpGs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--merge_CpGs"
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
            "position": 40,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for coverage2cytosine.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 50,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from coverage2cytosine.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_cytosines",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Cytosine report and context summary",
          "doc": "The CpG_report.txt or CX_report.txt lists chromosome, position, strand, methylated and unmethylated counts, context and trinucleotide. The separate cytosine_context_summary.txt summarizes contexts.",
          "outputBinding": {
            "glob": [
              "*.CpG_report.txt",
              "*/*.CpG_report.txt",
              "*.CX_report.txt",
              "*/*.CX_report.txt",
              "*.cytosine_context_summary.txt",
              "*/*.cytosine_context_summary.txt"
            ]
          }
        },
        {
          "id": "out_merged",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Merged CpG evidence",
          "doc": "The pooled path also writes *.CpG_report.merged_CpG_evidence.cov. It sums methylated and unmethylated counts across both CpG strands. One methylated plus two unmethylated calls on one strand and seven methylated on the other give 8/10, or 80 percent.",
          "outputBinding": {
            "glob": [
              "*.merged_CpG_evidence.cov",
              "*/*.merged_CpG_evidence.cov"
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --discordance_filter, --drach, --ffs, --gc, --genome, --gzip, --nome-seq, --parent_dir, --split_by_chromosome, -V, -h. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "genome"
              },
              {
                "input": "cov"
              },
              {
                "input": "output"
              },
              {
                "input": "outdir"
              },
              {
                "input": "cx"
              },
              {
                "input": "zero"
              },
              {
                "input": "threshold"
              },
              {
                "input": "merge"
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
        "rules": [
          {
            "key": "merge-without-cx",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "cx"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "merge"
              },
              "value": true
            }
          },
          {
            "key": "merge-without-threshold",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "threshold"
                }
              }
            },
            "doc": "Pooling rejects any explicitly supplied coverage threshold.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "merge"
              },
              "value": true
            }
          },
          {
            "key": "threshold-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threshold"
              },
              "value": 1
            },
            "doc": "Keep the supplied number inside the release's accepted range.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threshold"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "all-cpg",
            "label": "List all CpG strand positions",
            "doc": "Leave the coverage threshold unset to include positions with zero evidence. In the fixture positions 3 and 7 report zero methylated and zero unmethylated calls.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "output"
              },
              {
                "input": "cov"
              },
              {
                "input": "outdir"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "output"
              },
              {
                "input": "cov"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Leave the coverage threshold unset to include positions with zero evidence. In the fixture positions 3 and 7 report zero methylated and zero unmethylated calls.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "short"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sites"
                  },
                  {
                    "ref": {
                      "input": "cov"
                    },
                    "value": {
                      "class": "File",
                      "location": "example.bismark.cov"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-all-cpg",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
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
                      "op": "defined",
                      "ref": {
                        "input": "cov"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cx"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "zero"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "threshold"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cytosines"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ]
          },
          {
            "key": "covered-cx",
            "label": "List covered positions across contexts",
            "doc": "Select all contexts, require at least one observed call and report zero-based positions. The covered fixture sites appear as 1 and 5.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cx"
              },
              {
                "input": "zero"
              },
              {
                "input": "threshold"
              },
              {
                "input": "genome"
              },
              {
                "input": "output"
              },
              {
                "input": "cov"
              },
              {
                "input": "outdir"
              }
            ],
            "common": [
              {
                "input": "cx"
              },
              {
                "input": "zero"
              },
              {
                "input": "threshold"
              },
              {
                "input": "genome"
              },
              {
                "input": "output"
              },
              {
                "input": "cov"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select all contexts, require at least one observed call and report zero-based positions. The covered fixture sites appear as 1 and 5.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cx"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "zero"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "short"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sites"
                  },
                  {
                    "ref": {
                      "input": "cov"
                    },
                    "value": {
                      "class": "File",
                      "location": "example.bismark.cov"
                    }
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cx"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "zero"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "short"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sites"
                  },
                  {
                    "ref": {
                      "input": "cov"
                    },
                    "value": {
                      "class": "File",
                      "location": "example.bismark.cov"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-covered-cx",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cx"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "zero"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "threshold"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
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
                      "op": "defined",
                      "ref": {
                        "input": "cov"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cytosines"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ]
          },
          {
            "key": "pooled",
            "label": "Pool two strands at each CpG",
            "doc": "Use a reference with CpG dinucleotides. Read the additional merged cov table beside the original strand report.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "merge"
              },
              {
                "input": "genome"
              },
              {
                "input": "output"
              },
              {
                "input": "cov"
              }
            ],
            "common": [
              {
                "input": "merge"
              },
              {
                "input": "genome"
              },
              {
                "input": "output"
              },
              {
                "input": "cov"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a reference with CpG dinucleotides. Read the additional merged cov table beside the original strand report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "short"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sites"
                  },
                  {
                    "ref": {
                      "input": "cov"
                    },
                    "value": {
                      "class": "File",
                      "location": "example.bismark.cov"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pooled",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "merge"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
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
                      "op": "defined",
                      "ref": {
                        "input": "cov"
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
                          "input": "cx"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "zero"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "threshold"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cytosines",
              "merged"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for coverage2cytosine. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for coverage2cytosine. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "genome"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cov"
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
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cx"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "zero"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "threshold"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from coverage2cytosine. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from coverage2cytosine. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "genome"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cov"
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
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cx"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "zero"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "threshold"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ]
          },
          {
            "key": "cytosines",
            "label": "Cytosine report and context summary",
            "doc": "The CpG_report.txt or CX_report.txt lists chromosome, position, strand, methylated and unmethylated counts, context and trinucleotide. The separate cytosine_context_summary.txt summarizes contexts.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ]
          },
          {
            "key": "merged",
            "label": "Merged CpG evidence",
            "doc": "The pooled path also writes *.CpG_report.merged_CpG_evidence.cov. It sums methylated and unmethylated counts across both CpG strands. One methylated plus two unmethylated calls on one strand and seven methylated on the other give 8/10, or 80 percent.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/coverage2cytosine-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "merge"
              },
              "value": true
            }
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
      "id": "#bam2nuc",
      "class": "CommandLineTool",
      "label": "Compare aligned nucleotide composition with the genome",
      "doc": "Choose alignment QC for a Bismark BAM, or calculate the genome-only table before staging a read-only reference. The multicall spelling is taf-bismark bismark bam2nuc. The direct executable and the two-word multicall spelling are distinct argv routes. Keep the bismark prefix before the short subcommand.",
      "baseCommand": [
        "taf-bismark",
        "bam2nuc"
      ],
      "inputs": [
        {
          "id": "genome",
          "label": "Reference genome",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 40,
            "prefix": "--genome_folder",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Match cytosine calls against the reference sequence and chromosome names.\nValue: A directory containing the same reference chromosomes and names used for the data.\nIf omitted: The task requires a reference directory.\nConditions: Supply a visible directory, preserving reference FASTA filenames and contig names.\nExample: Use genome-work in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome_folder",
            "short": "-g"
          }
        },
        {
          "id": "bams",
          "label": "Alignments for composition QC",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 60,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read sequence and alignment records to compare sample and genomic composition.\nValue: One or more Bismark BAM files.\nIf omitted: Supply at least one for statistics. The genome-only task uses no alignments.\nConditions: Use the same reference sequence and chromosome names for the BAM and genome. Give inputs distinct stems when writing to one directory.\nExample: Use [\"sample.bam\"] in the indicated task."
        },
        {
          "id": "outdir",
          "label": "Destination directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 50,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the parent directory for the named products.\nValue: A writable directory path visible to the launched process.\nIf omitted: Use the current working directory.\nConditions: The specified directory must exist and be writable for the stats file.\nExample: Use out in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir"
          }
        },
        {
          "id": "only",
          "label": "Calculate reference composition alone",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--genomic_composition_only"
          },
          "doc": "Purpose: Stop after building or reusing the reference frequency table.\nValue: A switch taking no following value.\nIf omitted: Read BAM alignments to generate coverage statistics.\nConditions: No alignments are needed. The reference directory must be writable if its frequency table is missing.\nExample: Enable --genomic_composition_only.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genomic_composition_only"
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
            "position": 20,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for bam2nuc.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 30,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from bam2nuc.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_nucleotides",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Coverage composition",
          "doc": "One <alignment-stem>.nucleotide_stats.txt per BAM compares sampled counts with whole-genome counts. The sample columns count strand-oriented reference sequence over retained aligned positions. Substituting the BAM SEQ bases alone leaves the table unchanged. Alignments with I, D, S or N CIGAR operations are skipped.",
          "outputBinding": {
            "glob": [
              "*.nucleotide_stats.txt",
              "*/*.nucleotide_stats.txt"
            ]
          }
        },
        {
          "id": "out_frequencies",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Reference composition table",
          "doc": "genomic_nucleotide_frequencies.txt is cached in the reference directory. Even a BAM data job can write there on first use.",
          "outputBinding": {
            "glob": [
              "genomic_nucleotide_frequencies.txt",
              "*/genomic_nucleotide_frequencies.txt"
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --parent_dir, --samtools_path, -V, -h. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "genome"
              },
              {
                "input": "bams"
              },
              {
                "input": "outdir"
              },
              {
                "input": "only"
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
            "key": "genome",
            "label": "Prepare genomic base frequencies",
            "doc": "Use the genome directory alone. Inspect genomic_nucleotide_frequencies.txt inside that directory. Use a writable copy for the first calculation.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "only"
              },
              {
                "input": "genome"
              }
            ],
            "common": [
              {
                "input": "only"
              },
              {
                "input": "genome"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the genome directory alone. Inspect genomic_nucleotide_frequencies.txt inside that directory. Use a writable copy for the first calculation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "only"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genome-work"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-genome",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "only"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "frequencies"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
            ]
          },
          {
            "key": "alignment",
            "label": "Measure alignment composition",
            "doc": "Supply a Bismark BAM and matching reference. Precompute the frequency table if the reference will be mounted read-only.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "bams"
              },
              {
                "input": "outdir"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a Bismark BAM and matching reference. Precompute the frequency table if the reference will be mounted read-only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "composition"
                    }
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "composition"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-alignment",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "only"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "nucleotides",
              "frequencies"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for bam2nuc. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for bam2nuc. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "genome"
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "only"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from bam2nuc. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from bam2nuc. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "genome"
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "only"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
            ]
          },
          {
            "key": "nucleotides",
            "label": "Coverage composition",
            "doc": "One <alignment-stem>.nucleotide_stats.txt per BAM compares sampled counts with whole-genome counts. The sample columns count strand-oriented reference sequence over retained aligned positions. Substituting the BAM SEQ bases alone leaves the table unchanged. Alignments with I, D, S or N CIGAR operations are skipped.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "only"
                }
              }
            }
          },
          {
            "key": "frequencies",
            "label": "Reference composition table",
            "doc": "genomic_nucleotide_frequencies.txt is cached in the reference directory. Even a BAM data job can write there on first use.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bam2nuc-help/stdout.txt"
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
      "id": "#nome",
      "class": "CommandLineTool",
      "label": "Summarize per-read NOMe calls",
      "doc": "Use yacht-format calls from the extractor. The input has per-read segment and strand columns beyond a normal five-column call table. The program resolves a bare input filename and its output under --dir; an absolute input path overrides that parent for both. The multicall spelling is taf-bismark bismark nome. The direct executable and the two-word multicall spelling are distinct argv routes. Keep the bismark prefix before the short subcommand.",
      "baseCommand": [
        "taf-bismark",
        "NOMe_filtering"
      ],
      "inputs": [
        {
          "id": "genome",
          "label": "Reference genome",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--genome_folder",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Match cytosine calls against the reference sequence and chromosome names.\nValue: A directory containing the same reference chromosomes and names used for the data.\nIf omitted: The task requires a reference directory.\nConditions: Supply a visible directory, preserving reference FASTA filenames and contig names.\nExample: Use short in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome_folder",
            "short": "-g"
          }
        },
        {
          "id": "yacht",
          "label": "Yacht input filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 50,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Locate the extractor's per-read yacht text.\nValue: A bare filename in --dir or in the current directory.\nIf omitted: One input is required.\nConditions: Place the file where the launcher can see it, retaining its extra columns. A staged File with an absolute path changes the output location.\nExample: Use yacht.txt in the indicated task."
        },
        {
          "id": "outdir",
          "label": "Destination directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 40,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the parent directory for the named products.\nValue: A writable directory path visible to the launched process.\nIf omitted: Use the current working directory.\nConditions: Put the named yacht input here before running. Use a writable directory for the output.\nExample: Use nome in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir"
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
            "position": 10,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for NOMe_filtering.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 20,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from NOMe_filtering.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_nome_table",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Per-read methylation table",
          "doc": "<stem>.manOwar.txt.gz has read ID, chromosome, start/end and counts in the methylated/unmethylated CG and GC categories. The coordinate-related compatibility flags do not change its one-based output.",
          "outputBinding": {
            "glob": [
              "*.manOwar.txt.gz",
              "*/*.manOwar.txt.gz"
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --CX, --GC, --gzip, --merge_CpGs, --nome-seq, --parent_dir, --zero_based, -V, -h. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "genome"
              },
              {
                "input": "yacht"
              },
              {
                "input": "outdir"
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
            "key": "per-read",
            "label": "Summarize NOMe calls by read",
            "doc": "Put yacht.txt inside nome and provide the matching reference. Inspect the gzipped per-read counts, including CG and GC methylation.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "outdir"
              },
              {
                "input": "yacht"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "outdir"
              },
              {
                "input": "yacht"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Put yacht.txt inside nome and provide the matching reference. Inspect the gzipped per-read counts, including CG and GC methylation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "short"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "nome"
                  },
                  {
                    "ref": {
                      "input": "yacht"
                    },
                    "value": "yacht.txt"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-per-read",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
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
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "yacht"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "yacht"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/NOMe_filtering-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "nome-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/NOMe_filtering-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for NOMe_filtering. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for NOMe_filtering. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "genome"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "yacht"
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
                          "input": "version"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/NOMe_filtering-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/NOMe_filtering-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from NOMe_filtering. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from NOMe_filtering. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "genome"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "yacht"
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
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/NOMe_filtering-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/NOMe_filtering-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/NOMe_filtering-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/NOMe_filtering-help/stdout.txt"
            ]
          },
          {
            "key": "nome-table",
            "label": "Per-read methylation table",
            "doc": "<stem>.manOwar.txt.gz has read ID, chromosome, start/end and counts in the methylated/unmethylated CG and GC categories. The coordinate-related compatibility flags do not change its one-based output.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/NOMe_filtering-help/stdout.txt"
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
      "label": "Remove reads with apparent incomplete conversion",
      "doc": "Count methylated non-CG observations, or apply a percentage cutoff after a minimum number of calls. A failing mate removes the entire pair. The multicall spelling is taf-bismark bismark filter. The direct executable and the two-word multicall spelling are distinct argv routes. Keep the bismark prefix before the short subcommand.",
      "baseCommand": [
        "taf-bismark",
        "filter_non_conversion"
      ],
      "inputs": [
        {
          "id": "bams",
          "label": "Input alignments",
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
          "doc": "Purpose: Read Bismark XM calls to classify each read or pair.\nValue: One or more Bismark BAM files in processing order.\nIf omitted: A named data job requires one or more input files.\nConditions: Use distinct stems in a shared output directory. For paired data keep mates adjacent and in the original read order.\nExample: Use [\"sample.bam\"] in the indicated task."
        },
        {
          "id": "single",
          "label": "Single-end layout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--single"
          },
          "doc": "Purpose: Process individual alignments.\nValue: A switch taking no following value.\nIf omitted: Inspect the Bismark header for library layout unless the other explicit mode is selected.\nConditions: Use the switch matching the alignment layout. Keep paired records together in read-name order.\nExample: Enable --single.",
          "taffish:cli": {
            "origin": "local",
            "long": "--single",
            "short": "-s"
          }
        },
        {
          "id": "paired",
          "label": "Paired-end layout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--paired"
          },
          "doc": "Purpose: Process the two mates as a unit.\nValue: A switch taking no following value.\nIf omitted: Inspect the Bismark header for library layout unless the other explicit mode is selected.\nConditions: Use the switch matching the alignment layout. Keep paired records together in read-name order.\nExample: Enable --paired.",
          "taffish:cli": {
            "origin": "local",
            "long": "--paired",
            "short": "-p"
          }
        },
        {
          "id": "threshold",
          "label": "Removal count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--threshold"
          },
          "doc": "Purpose: Remove a read or pair when its methylated non-CG count reaches the threshold.\nValue: Positive integer count of methylated non-CG calls.\nIf omitted: Use 3.\nConditions: Even when a percent cutoff is supplied, an explicit invalid threshold fails.\nExample: Use 3 in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threshold"
          }
        },
        {
          "id": "percent",
          "label": "Removal percentage",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--percentage_cutoff"
          },
          "doc": "Purpose: Switch from an absolute count to a non-CG percentage.\nValue: Integer percentage from 0 through 100.\nIf omitted: Use count-based removal.\nConditions: A minimum number of calls must be available. Cannot combine with --consecutive.\nExample: Use 50 in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--percentage_cutoff"
          }
        },
        {
          "id": "minimum",
          "label": "Minimum non-CG calls",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--minimum_count"
          },
          "doc": "Purpose: Require enough non-CG observations before percentage-based removal.\nValue: Positive integer number of calls.\nIf omitted: In percent mode use 5.\nConditions: This value affects percent mode.\nExample: Use 5 in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--minimum_count"
          }
        },
        {
          "id": "consecutive",
          "label": "Require a run of methylated calls",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--consecutive"
          },
          "doc": "Purpose: Count consecutive methylated non-CG calls; an unmethylated cytosine resets the run.\nValue: A switch taking no following value.\nIf omitted: Count methylated non-CG calls without requiring consecutive calls.\nConditions: Cannot combine with --percentage_cutoff.\nExample: Enable --consecutive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--consecutive"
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
            "position": 40,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for filter_non_conversion.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 50,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from filter_non_conversion.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_filtered",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Kept and removed reads",
          "doc": "Beside each input, read .nonCG_filtered.bam for retained reads and .nonCG_removed_seqs.bam for removed reads. A staged input needs a writable parent. The launcher's working directory and all named paths must be visible to the container. A read-only staged input cannot receive new siblings. Provide a writable working copy.",
          "outputBinding": {
            "glob": [
              "*.nonCG_filtered.bam",
              "*/*.nonCG_filtered.bam",
              "*.nonCG_removed_seqs.bam",
              "*/*.nonCG_removed_seqs.bam"
            ]
          }
        },
        {
          "id": "out_counts",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Conversion-filter counts",
          "doc": "The sidecar .non-conversion_filtering.txt reports reads or pairs analyzed and removed.",
          "outputBinding": {
            "glob": [
              "*.non-conversion_filtering.txt",
              "*/*.non-conversion_filtering.txt"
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --samtools_path, -V, -h. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "bams"
              },
              {
                "input": "single"
              },
              {
                "input": "paired"
              },
              {
                "input": "threshold"
              },
              {
                "input": "percent"
              },
              {
                "input": "minimum"
              },
              {
                "input": "consecutive"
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
        "rules": [
          {
            "key": "single-without-paired",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "paired"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "single"
              },
              "value": true
            }
          },
          {
            "key": "percentage-without-run",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "consecutive"
                }
              }
            },
            "doc": "Percentage filtering excludes consecutive-call mode.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "percent"
              }
            }
          },
          {
            "key": "threshold-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threshold"
              },
              "value": 1
            },
            "doc": "Keep the supplied number inside the release's accepted range.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threshold"
              }
            }
          },
          {
            "key": "percent-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "percent"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "percent"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "Keep the supplied number inside the release's accepted range.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "percent"
              }
            }
          },
          {
            "key": "minimum-in-percentage-mode",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "minimum"
              },
              "value": 1
            },
            "doc": "When a percentage is set, an explicit minimum call count must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "percent"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "minimum"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "single",
            "label": "Filter single-end data",
            "doc": "Supply the Bismark single-end alignment. Use the named output locations in the result cards.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "single"
              },
              {
                "input": "bams"
              }
            ],
            "common": [
              {
                "input": "single"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the Bismark single-end alignment. Use the named output locations in the result cards.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "single"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "threshold"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "percent"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "minimum"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "consecutive"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "filtered",
              "counts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ]
          },
          {
            "key": "paired",
            "label": "Filter paired-end data",
            "doc": "Supply the Bismark paired alignment with adjacent mates. Reports count pairs in paired mode.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "paired"
              },
              {
                "input": "bams"
              }
            ],
            "common": [
              {
                "input": "paired"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the Bismark paired alignment with adjacent mates. Reports count pairs in paired mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "paired_pe.bam"
                      }
                    ]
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
                      "op": "eq",
                      "ref": {
                        "input": "paired"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "threshold"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "percent"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "minimum"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "consecutive"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "filtered",
              "counts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ]
          },
          {
            "key": "run",
            "label": "Filter runs of non-converted cytosines",
            "doc": "Use a count of three consecutive calls on a single-end BAM.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "single"
              },
              {
                "input": "consecutive"
              },
              {
                "input": "bams"
              },
              {
                "input": "threshold"
              }
            ],
            "common": [
              {
                "input": "single"
              },
              {
                "input": "consecutive"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a count of three consecutive calls on a single-end BAM.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "consecutive"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "consecutive"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-run",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "single"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "consecutive"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "percent"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "minimum"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "filtered",
              "counts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ]
          },
          {
            "key": "percentage",
            "label": "Filter by non-CG percentage",
            "doc": "Use a percentage cutoff after at least five non-CG observations, with adjacent mates for paired data.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "paired"
              },
              {
                "input": "percent"
              },
              {
                "input": "bams"
              },
              {
                "input": "minimum"
              }
            ],
            "common": [
              {
                "input": "paired"
              },
              {
                "input": "percent"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a percentage cutoff after at least five non-CG observations, with adjacent mates for paired data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "percent"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "paired_pe.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "percent"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "paired_pe.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-percentage",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "paired"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "percent"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "threshold"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "consecutive"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "filtered",
              "counts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for filter_non_conversion. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for filter_non_conversion. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "threshold"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "percent"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "minimum"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "consecutive"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from filter_non_conversion. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from filter_non_conversion. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "threshold"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "percent"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "minimum"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "consecutive"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ]
          },
          {
            "key": "filtered",
            "label": "Kept and removed reads",
            "doc": "Beside each input, read .nonCG_filtered.bam for retained reads and .nonCG_removed_seqs.bam for removed reads. A staged input needs a writable parent. The launcher's working directory and all named paths must be visible to the container. A read-only staged input cannot receive new siblings. Provide a writable working copy.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
            ]
          },
          {
            "key": "counts",
            "label": "Conversion-filter counts",
            "doc": "The sidecar .non-conversion_filtering.txt reports reads or pairs analyzed and removed.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/filter_non_conversion-help/stdout.txt"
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
      "id": "#consistency",
      "class": "CommandLineTool",
      "label": "Split reads by methylation consistency",
      "doc": "Classify each read, or sum calls across mates, before rounding percent methylation to one decimal place and comparing to the inclusive lower and upper cutoffs. Reads below the minimum count do not enter any of the three BAM classes. The multicall spelling is taf-bismark bismark consistency. The direct executable and the two-word multicall spelling are distinct argv routes. Keep the bismark prefix before the short subcommand.",
      "baseCommand": [
        "taf-bismark",
        "methylation_consistency"
      ],
      "inputs": [
        {
          "id": "bams",
          "label": "Input alignments",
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
          "doc": "Purpose: Read aligned Bismark XM fields and classify the read or pair.\nValue: One or more Bismark BAM files in processing order.\nIf omitted: A named data job requires one or more input files.\nConditions: Use distinct stems in a shared output directory. For paired data keep mates adjacent and in the original read order.\nExample: Use [\"sample.bam\"] in the indicated task."
        },
        {
          "id": "single",
          "label": "Single-end layout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--single_end"
          },
          "doc": "Purpose: Process individual alignments.\nValue: A switch taking no following value.\nIf omitted: Inspect the Bismark header for library layout unless the other explicit mode is selected.\nConditions: Use the switch matching the alignment layout. Keep paired records together in read-name order.\nExample: Enable --single_end.",
          "taffish:cli": {
            "origin": "local",
            "long": "--single_end",
            "short": "-s"
          }
        },
        {
          "id": "paired",
          "label": "Paired-end layout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--paired_end"
          },
          "doc": "Purpose: Process the two mates as a unit.\nValue: A switch taking no following value.\nIf omitted: Inspect the Bismark header for library layout unless the other explicit mode is selected.\nConditions: Use the switch matching the alignment layout. Keep paired records together in read-name order.\nExample: Enable --paired_end.",
          "taffish:cli": {
            "origin": "local",
            "long": "--paired_end",
            "short": "-p"
          }
        },
        {
          "id": "minimum",
          "label": "Minimum observations per read",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--min-count"
          },
          "doc": "Purpose: Require sufficient context-specific calls before classification.\nValue: Nonnegative integer count per read or paired fragment. An explicit zero is accepted.\nIf omitted: Use 5.\nConditions: With zero, records with no calls of the selected context can disappear from both the totals and the too-few group. At the default or a positive count inspect the too-few line as well as the three BAMs.\nExample: Use 1 in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-count",
            "short": "-m"
          }
        },
        {
          "id": "lower",
          "label": "Unmethylated cutoff",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--lower_threshold"
          },
          "doc": "Purpose: Assign a fragment at or below this methylation percentage to the unmethylated group.\nValue: Integer percentage from 0 to 49 inclusive.\nIf omitted: Use 10 percent.\nConditions: The upper cutoff defines the other edge of the mixed group.\nExample: Use 0 in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lower_threshold"
          }
        },
        {
          "id": "upper",
          "label": "Methylated cutoff",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--upper_threshold"
          },
          "doc": "Purpose: Assign a fragment at or above this methylation percentage to the methylated group.\nValue: Integer percentage from 51 to 100 inclusive.\nIf omitted: Use 90 percent.\nConditions: Values strictly between lower and upper cutoffs are mixed.\nExample: Use 100 in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--upper_threshold"
          }
        },
        {
          "id": "chh",
          "label": "Classify CHH calls",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--chh"
          },
          "doc": "Purpose: Use H/h calls instead of Z/z calls.\nValue: A switch taking no following value.\nIf omitted: Use CpG calls.\nConditions: The CHH path is experimental and adds _CHH to the filenames.\nExample: Enable --chh.",
          "taffish:cli": {
            "origin": "local",
            "long": "--chh"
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
            "position": 40,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for methylation_consistency.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 50,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from methylation_consistency.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_classes",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Three alignment classes",
          "doc": "The input stem gains _all_meth.bam, _all_unmeth.bam or _mixed_meth.bam, with an additional _CHH in CHH mode. Files are written beside each input. The launcher's working directory and all named paths must be visible to the container. A read-only staged input cannot receive new siblings. Provide a writable working copy.",
          "outputBinding": {
            "glob": [
              "*_all_meth.bam",
              "*/*_all_meth.bam",
              "*_all_unmeth.bam",
              "*/*_all_unmeth.bam",
              "*_mixed_meth.bam",
              "*/*_mixed_meth.bam"
            ]
          }
        },
        {
          "id": "out_class_counts",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Consistency report",
          "doc": "Read total, each assigned class and the too-few-calls count in *_consistency_report.txt. At --min-count 0, fragments with no selected-context observations contribute to neither this total nor the too-few row.",
          "outputBinding": {
            "glob": [
              "*_consistency_report.txt",
              "*/*_consistency_report.txt"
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --quiet, --samtools_path, -V, -h. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "bams"
              },
              {
                "input": "single"
              },
              {
                "input": "paired"
              },
              {
                "input": "minimum"
              },
              {
                "input": "lower"
              },
              {
                "input": "upper"
              },
              {
                "input": "chh"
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
        "rules": [
          {
            "key": "single-without-paired",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "paired"
                }
              }
            },
            "doc": "Choose compatible modes. These two options cannot operate together.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "single"
              },
              "value": true
            }
          },
          {
            "key": "lower-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "lower"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "lower"
                  },
                  "value": 49
                }
              ]
            },
            "doc": "Keep the supplied number inside the release's accepted range.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "lower"
              }
            }
          },
          {
            "key": "upper-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "upper"
                  },
                  "value": 51
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "upper"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "Keep the supplied number inside the release's accepted range.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "upper"
              }
            }
          },
          {
            "key": "minimum-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "minimum"
              },
              "value": 0
            },
            "doc": "Keep the supplied number inside the release's accepted range.",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "minimum"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "single",
            "label": "Classify single-end data",
            "doc": "Supply the Bismark single-end alignment. Use the named output locations in the result cards.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "single"
              },
              {
                "input": "bams"
              },
              {
                "input": "minimum"
              }
            ],
            "common": [
              {
                "input": "single"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the Bismark single-end alignment. Use the named output locations in the result cards.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "single"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "lower"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "upper"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "chh"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "classes",
              "class-counts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ]
          },
          {
            "key": "paired",
            "label": "Classify paired-end data",
            "doc": "Supply the Bismark paired alignment with adjacent mates. Reports count pairs in paired mode.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "paired"
              },
              {
                "input": "bams"
              },
              {
                "input": "minimum"
              }
            ],
            "common": [
              {
                "input": "paired"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the Bismark paired alignment with adjacent mates. Reports count pairs in paired mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "paired_pe.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "paired_pe.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": 1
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
                      "op": "eq",
                      "ref": {
                        "input": "paired"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "lower"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "upper"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "chh"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "classes",
              "class-counts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ]
          },
          {
            "key": "chh",
            "label": "Classify fragments using CHH calls",
            "doc": "Select experimental CHH mode, explicit lower and upper percentages and a minimum per-read call count.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "single"
              },
              {
                "input": "chh"
              },
              {
                "input": "bams"
              },
              {
                "input": "lower"
              },
              {
                "input": "minimum"
              },
              {
                "input": "upper"
              }
            ],
            "common": [
              {
                "input": "single"
              },
              {
                "input": "chh"
              },
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select experimental CHH mode, explicit lower and upper percentages and a minimum per-read call count.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chh"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chh"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "lower"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "upper"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-chh",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "single"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "chh"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "classes",
              "class-counts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for methylation_consistency. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for methylation_consistency. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "minimum"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "lower"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "upper"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "chh"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from methylation_consistency. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from methylation_consistency. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "single"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "minimum"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "lower"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "upper"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "chh"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ]
          },
          {
            "key": "classes",
            "label": "Three alignment classes",
            "doc": "The input stem gains _all_meth.bam, _all_unmeth.bam or _mixed_meth.bam, with an additional _CHH in CHH mode. Files are written beside each input. The launcher's working directory and all named paths must be visible to the container. A read-only staged input cannot receive new siblings. Provide a writable working copy.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
            ]
          },
          {
            "key": "class-counts",
            "label": "Consistency report",
            "doc": "Read total, each assigned class and the too-few-calls count in *_consistency_report.txt. At --min-count 0, fragments with no selected-context observations contribute to neither this total nor the too-few row.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/methylation_consistency-help/stdout.txt"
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
      "id": "#report",
      "class": "CommandLineTool",
      "label": "Generate single-sample HTML reports",
      "doc": "Use a Bismark alignment report as the data source. For discovery, run in a populated reports directory. Optional companions are sought by name, and the native literal none suppresses a companion search. The multicall spelling is taf-bismark bismark report. The direct executable and the two-word multicall spelling are distinct argv routes. Keep the bismark prefix before the short subcommand.",
      "baseCommand": [
        "taf-bismark",
        "bismark2report"
      ],
      "inputs": [
        {
          "id": "alignment",
          "label": "Alignment report",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--alignment_report",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the sample with a valid Bismark alignment report.\nValue: A Bismark _SE_report.txt or _PE_report.txt text file.\nIf omitted: Discover *E_report.txt in the current directory.\nConditions: When multiple reports are discovered each receives its own output.\nExample: Use sample_bismark_bt2_SE_report.txt in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--alignment_report"
          }
        },
        {
          "id": "output",
          "label": "HTML filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 40,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the name of a single report.\nValue: A filename such as sample.html.\nIf omitted: Derive the output name from the alignment report.\nConditions: Use only when generating one report.\nExample: Use sample.html in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "outdir",
          "label": "Destination directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 50,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the parent directory for the named products.\nValue: A writable directory path visible to the launched process.\nIf omitted: Use the current working directory.\nConditions: Use a writable destination. Auto-discovery of alignment inputs still examines the current directory.\nExample: Use out in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir"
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
            "position": 10,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for bismark2report.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 20,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from bismark2report.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_html",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Per-sample HTML",
          "doc": "One HTML document per matched alignment report, or the single explicitly named file. Find it in --dir or the working directory.",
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --dedup_report, --man, --mbias_report, --nucleotide_report, --splitting_report, --verbose, -V, -h. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "alignment"
              },
              {
                "input": "output"
              },
              {
                "input": "outdir"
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
            "key": "explicit",
            "label": "Render one sample report",
            "doc": "Use the saved single-end or paired-end alignment report. Optional matching QC reports can add sections. The result is a self-contained HTML file.",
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
                "input": "outdir"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "alignment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the saved single-end or paired-end alignment report. Optional matching QC reports can add sections. The result is a self-contained HTML file.",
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
                      "location": "sample_bismark_bt2_SE_report.txt"
                    }
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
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
                      "location": "sample_bismark_bt2_SE_report.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sample.html"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "out"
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
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2report-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2report-help/stdout.txt"
            ]
          },
          {
            "key": "discover",
            "label": "Render reports in the current directory",
            "doc": "Start with a working directory containing one or more *E_report.txt files. The fixture supplies one SE and one PE report. An ordinary empty CWL working directory lacks those inputs.",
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
                "doc": "Start with a working directory containing one or more *E_report.txt files. The fixture supplies one SE and one PE report. An ordinary empty CWL working directory lacks those inputs.",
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
                "key": "select-discover",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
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
                          "input": "output"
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
                "doc": "Leave --alignment_report, --output and --dir unset and keep --help and --version off. This task looks for existing reports in the working directory; use the explicit-file task to supply paths.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2report-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2report-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for bismark2report. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for bismark2report. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "alignment"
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
                          "input": "outdir"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2report-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2report-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from bismark2report. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from bismark2report. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                          "input": "alignment"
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
                          "input": "outdir"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2report-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2report-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2report-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2report-help/stdout.txt"
            ]
          },
          {
            "key": "html",
            "label": "Per-sample HTML",
            "doc": "One HTML document per matched alignment report, or the single explicitly named file. Find it in --dir or the working directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2report-help/stdout.txt"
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
      "id": "#summary",
      "class": "CommandLineTool",
      "label": "Summarize a project across samples",
      "doc": "Use matched BAM names and the underlying Bismark text reports. The program derives the data from the companion reports. BAM bytes alone cannot supply the numbers. The multicall spelling is taf-bismark bismark summary. The direct executable and the two-word multicall spelling are distinct argv routes. Keep the bismark prefix before the short subcommand.",
      "baseCommand": [
        "taf-bismark",
        "bismark2summary"
      ],
      "inputs": [
        {
          "id": "bams",
          "label": "Sample BAM filenames",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 40,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Use each supplied name to locate the sample's text reports in the same directory.\nValue: One or more Bismark BAM file paths in the desired sample order. The Rust summary reads the derived report files; it does not open BAM records.\nIf omitted: Search the current directory for standard Bowtie 2 and HISAT2 Bismark BAM filename suffixes.\nConditions: Supply the adjacent alignment report for every BAM name. Counts and row identity come from the associated reports and names. The order or contents of BAM records play no part.\nExample: Use [\"sample_bismark_bt2.bam\", \"paired_bismark_bt2_pe.bam\"] in the indicated task."
        },
        {
          "id": "stem",
          "label": "Output basename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--basename",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name both the project table and the HTML report.\nValue: A basename without the final .txt or .html extension.\nIf omitted: Use bismark_summary_report.\nConditions: The file names gain .txt and .html.\nExample: Use project in the indicated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--basename",
            "short": "-o"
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
            "position": 10,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the installed usage for bismark2summary.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --help.",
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
            "position": 20,
            "prefix": "--version"
          },
          "doc": "Purpose: Read the executable and release version string from bismark2summary.\nValue: A switch taking no following value.\nIf omitted: Leave this query unrequested.\nConditions: Issue this query alone; no data input is needed.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "out_project_html",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Project HTML",
          "doc": "The basename gains .html. Open it alongside the text table and check sample order and the data available per sample.",
          "outputBinding": {
            "glob": [
              "*.html",
              "*/*.html"
            ]
          }
        },
        {
          "id": "out_project_table",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Project summary table",
          "doc": "The basename gains .txt. One row per BAM lists total, aligned and unaligned reads or pairs plus methylation counts. Optional unavailable sections yield empty cells. The default matcher below collects bismark_summary_report.txt and the typed example project.txt; other custom basenames require explicit retrieval.",
          "outputBinding": {
            "glob": [
              "bismark_summary_report.txt",
              "*/bismark_summary_report.txt",
              "project.txt",
              "*/project.txt"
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
          "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional spellings in this release's help are outside the checked task bindings: --man, --title, --verbose, -V, -h. See the version-specific help for their arguments."
        ],
        "missingOutputs": [
          "Named-output matchers inspect the CWL working directory and its first non-hidden subdirectory. Files beside staged inputs, externally mounted resources, custom names or deeper directories can require manual recovery. The runner separately records stderr."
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
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Release executable presence and documented help/version queries in the fixed, offline Linux arm64 package. Analysis tasks have separately identified fixture evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/result.json"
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
                "input": "bams"
              },
              {
                "input": "stem"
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
            "key": "explicit",
            "label": "Summarize named samples",
            "doc": "Supply names in the desired table order. For sample_bismark_bt2.bam make the matching sample_bismark_bt2_SE_report.txt reachable beside it. For paired_bismark_bt2_pe.bam supply paired_bismark_bt2_PE_report.txt. Stage all matching reports in the same visible directory; a runner that stages only BAMs cannot generate the summary.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bams"
              },
              {
                "input": "stem"
              }
            ],
            "common": [
              {
                "input": "bams"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply names in the desired table order. For sample_bismark_bt2.bam make the matching sample_bismark_bt2_SE_report.txt reachable beside it. For paired_bismark_bt2_pe.bam supply paired_bismark_bt2_PE_report.txt. Stage all matching reports in the same visible directory; a runner that stages only BAMs cannot generate the summary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample_bismark_bt2.bam"
                      },
                      {
                        "class": "File",
                        "location": "paired_bismark_bt2_pe.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Use the selected output or analysis options on the same fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bams"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample_bismark_bt2.bam"
                      },
                      {
                        "class": "File",
                        "location": "paired_bismark_bt2_pe.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "stem"
                    },
                    "value": "project"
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
                          "op": "defined",
                          "ref": {
                            "input": "bams"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "min": 1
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "project-html",
              "project-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
            ]
          },
          {
            "key": "discover",
            "label": "Summarize samples in the current directory",
            "doc": "Supply a working directory containing the BAM filenames and matching reports. Discovery scans suffixes bismark_bt2.bam, bismark_bt2_pe.bam, bismark_hisat2.bam and bismark_hisat2_pe.bam. Custom basenames need the explicit mode.",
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
                "doc": "Supply a working directory containing the BAM filenames and matching reports. Discovery scans suffixes bismark_bt2.bam, bismark_bt2_pe.bam, bismark_hisat2.bam and bismark_hisat2_pe.bam. Custom basenames need the explicit mode.",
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
                "key": "select-discover",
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stem"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "project-html",
              "project-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "Read the installed usage for bismark2summary. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the installed usage for bismark2summary. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stem"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read version information",
            "doc": "Read the executable and release version string from bismark2summary. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                "doc": "Read the executable and release version string from bismark2summary. Read the query from captured stdout; consult stderr for any diagnostics.",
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
                              "input": "bams"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bams"
                          },
                          "max": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stem"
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
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured byte-for-byte in capture.stdout. The selected task identifies any data stream or named files. Queries normally print their text here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native warnings, progress, mapping rates and failure reasons may appear on stderr. Inspect both the exit status and named results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
            ]
          },
          {
            "key": "project-html",
            "label": "Project HTML",
            "doc": "The basename gains .html. Open it alongside the text table and check sample order and the data available per sample.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
            ]
          },
          {
            "key": "project-table",
            "label": "Project summary table",
            "doc": "The basename gains .txt. One row per BAM lists total, aligned and unaligned reads or pairs plus methylation counts. Optional unavailable sections yield empty cells. The default matcher below collects bismark_summary_report.txt and the typed example project.txt; other custom basenames require explicit retrieval.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bismark/3.1.0-r1/rev-1/source/release-01/bismark2summary-help/stdout.txt"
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
