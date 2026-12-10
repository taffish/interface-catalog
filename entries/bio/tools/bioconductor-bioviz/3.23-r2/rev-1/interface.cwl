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
  "taffish:entryBasis": "The fixed r2 tag declares four packaged commands: R, Rscript, bioviz-runtime-info and bioviz-tree. The graph also describes the package launcher and the documented R CMD dispatcher. Its 18 delegated help paths were checked against the fixed Linux ARM64 release.",
  "taffish:app": {
    "repository": "https://github.com/taffish/bioconductor-bioviz",
    "name": "bioconductor-bioviz",
    "version": "3.23-r2",
    "command": "taf-bioconductor-bioviz"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "TAFFISH BioViz package launcher",
      "doc": "Choose #tree to plot one supplied Newick tree, #runtime-info for installed package versions, #rscript to run a trusted program, #r for the R interpreter or #r-cmd to inspect its command suite. Without arguments this launcher selects Rscript. The wrapper sends a leading bare script path to command mode even after --. Use taf-bioconductor-bioviz Rscript plot.R. Option-leading invocations after -- use Rscript, for example -- --version.",
      "baseCommand": [
        "taf-bioconductor-bioviz"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the package help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Show the packaging help.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the packaging version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Show the package identity.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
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
            "position": -50,
            "prefix": "--compile"
          },
          "doc": "Purpose: Compile the default invocation without starting Rscript.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --compile.",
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
          "doc": "Package help, packaging identity and generated runner text go to capture.stdout.",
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
          "doc": "Package help, packaging identity and generated runner text go to capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for launcher and compile diagnostics."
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
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Tagged launcher queries and compile-only routing."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/launcher-01/result.json"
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
            "doc": "Show the packaging help. Read the package's command list and usage in capture.stdout.",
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
                "doc": "Show the packaging help. Read the package's command list and usage in capture.stdout.",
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
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/launcher-01/wrapper-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-help",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/launcher-01/wrapper-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read the packaging version",
            "doc": "Show the package identity. Read bioconductor-bioviz 3.23-r2 in capture.stdout.",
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
                "doc": "Show the package identity. Read bioconductor-bioviz 3.23-r2 in capture.stdout.",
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
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/launcher-01/wrapper-version/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-version",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/launcher-01/wrapper-version/stdout.txt"
            ]
          },
          {
            "key": "compile",
            "label": "Inspect the generated runner",
            "doc": "Compile the default invocation without starting Rscript. The generated shell command is in capture.stdout.",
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
                "doc": "Compile the default invocation without starting Rscript. The generated shell command is in capture.stdout.",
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
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/launcher-01/compile-default/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-compile",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/launcher-01/compile-default/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Package help, packaging identity and generated runner text go to capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed-commands.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for launcher and compile diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed-commands.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Read the package help",
            "doc": "Read the package's command list and usage in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/launcher-01/wrapper-help/stdout.txt"
            ]
          },
          {
            "key": "query-version",
            "label": "Read the packaging version",
            "doc": "Read bioconductor-bioviz 3.23-r2 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/launcher-01/wrapper-version/stdout.txt"
            ]
          },
          {
            "key": "query-compile",
            "label": "Inspect the generated runner",
            "doc": "The generated shell command is in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/launcher-01/compile-default/stdout.txt"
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
      "id": "#r",
      "class": "CommandLineTool",
      "label": "Run trusted scripts with R",
      "doc": "Use RHOME to locate this installation. Select a named file, expression or finite stdin for execution, or #r-cmd for the command suite. The example files and their inputs are supplied as linked evidence. The CWL form describes an externally connected stream for the stdin tasks. Selecting a task or passing a dash does not connect it.",
      "baseCommand": [
        "taf-bioconductor-bioviz",
        "R"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the command options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Display help from the selected installed command.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the installed tool version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Display the version of the selected command.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "home",
          "label": "Locate the R installation",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "RHOME"
          },
          "doc": "Purpose: Print the R installation directory and exit.\nValue: The literal command token RHOME, with no argument.\nIf omitted: The interpreter selects a different task.\nConditions: Use the R executable for this query. The path identifies the fixed Linux runtime.\nExample: Enable RHOME to print /usr/local/lib/R."
        },
        {
          "id": "vanilla",
          "label": "Use a clean R startup",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--vanilla"
          },
          "doc": "Purpose: Combine --no-save, --no-restore, --no-site-file, --no-init-file and --no-environ for this run.\nValue: A switch taking no value.\nIf omitted: R uses its usual profiles, environment files and workspace startup behavior. The plain -f example shows the banner and echoed source.\nConditions: Use for an isolated reproducible file or finite input example. It does not determine the contents of a user's script.\nExample: Enable --vanilla before the program.",
          "taffish:cli": {
            "origin": "local",
            "long": "--vanilla"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress interactive banners and prompts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--slave"
          },
          "doc": "Purpose: Run an R program with quiet noninteractive output.\nValue: A switch taking no value.\nIf omitted: R can print a banner, prompts and echoed input commands.\nConditions: Use the R executable for this field. This release also accepts the documented --no-echo and -s spellings. They gave the same output as --slave with the test program. --quiet only suppresses the startup message.\nExample: Enable --slave with sum.R.",
          "taffish:cli": {
            "origin": "local",
            "long": "--slave"
          }
        },
        {
          "id": "expression",
          "label": "R expression",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Evaluate one trusted R expression as a single argument.\nValue: One expression string.\nIf omitted: The interpreter expects another program source in the execution tasks.\nConditions: Use one argument. The draft5 transport rejects shell-sensitive characters, including the less-than sign in x <- 2L. Use a named R file for those expressions or for multiline source.\nExample: Use cat(2L+3L) to write 5.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "program",
          "label": "Named R program",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read trusted R source from a local named file.\nValue: One readable File containing complete R source.\nIf omitted: Choose a separate expression or finite program-stream task when there is no named program.\nConditions: Rscript takes the program positionally; R takes -f followed by its path. Pass Rscript explicitly for scripts through this package.\nExample: Use sum.R containing cat(sum(c(2L,3L)), \"\\n\", sep=\"\").",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "args_marker",
          "label": "Start trailing R arguments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--args"
          },
          "doc": "Purpose: Mark the remaining R command-line words as arguments for the program.\nValue: A switch with no following value of its own.\nIf omitted: The R executable does not enter its trailing-argument section.\nConditions: Use with the R executable before the argument list. Rscript has a separate positional form.\nExample: Enable --args before left and two words.",
          "taffish:cli": {
            "origin": "local",
            "long": "--args"
          }
        },
        {
          "id": "arguments",
          "label": "Arguments passed to the R program",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Give ordered trailing character values to the trusted program.\nValue: An array of strings in program order. A value containing spaces is one argument.\nIf omitted: The program sees no trailing arguments.\nConditions: With R use --args before these values. Rscript places them after its named script or stdin selector and passes them directly to commandArgs(trailingOnly=TRUE).\nExample: Use left and two words as two distinct values."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read printed results in capture.stdout. A named R script can instead write its own files. R can also echo commands and a banner when a quiet flag is omitted.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "The named-file and expression examples leave stdin unused. For piped program source, connect finite R text to the direct wrapper or a caller that supplies the process stdin. This CWL entry has no executable stdin redirection."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read printed results in capture.stdout. A named R script can instead write its own files. R can also echo commands and a banner when a quiet flag is omitted."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Interpreter and script diagnostics go to stderr. An error can leave files already written by that program."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Advanced startup, workspace, environment, debugging, GUI, memory and encoding controls are described in the bundled help. Arbitrary interactive sessions, user code, filenames and script-created output paths require their own run. These forms cover finite trusted local examples on Linux ARM64.",
          "R can run interactively on a terminal, reading commands at its prompt. Exit with q() and choose how to handle any workspace. A noninteractive CWL job with closed stdin is separate from that terminal session. No interactive GUI was tested. The native spellings -h, --file=FILE, --no-echo and -s are described with their main form. --quiet/-q suppresses the startup banner only. R CMD has a separate entry. Interactive plotting devices and SDK build operations were not exercised."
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
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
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
                "input": "home"
              },
              {
                "input": "vanilla"
              },
              {
                "input": "quiet"
              },
              {
                "input": "expression"
              },
              {
                "input": "program"
              },
              {
                "input": "args_marker"
              },
              {
                "input": "arguments"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the command options",
            "doc": "Display help from the selected installed command. Read the installed R syntax and switches in capture.stdout.",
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
                "doc": "Display help from the selected installed command. Read the installed R syntax and switches in capture.stdout.",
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
                          "input": "home"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "vanilla"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "quiet"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "args_marker"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-help",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read the installed tool version",
            "doc": "Display the version of the selected command. Read R version 4.6.0 in capture.stdout.",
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
                "doc": "Display the version of the selected command. Read R version 4.6.0 in capture.stdout.",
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
                          "input": "home"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "vanilla"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "quiet"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "args_marker"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-version/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-version",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-version/stdout.txt"
            ]
          },
          {
            "key": "home",
            "label": "Locate the R runtime",
            "doc": "Print /usr/local/lib/R to capture.stdout. No input file or stream is required.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "home"
              }
            ],
            "common": [
              {
                "input": "home"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print /usr/local/lib/R to capture.stdout. No input file or stream is required.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "home"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-home",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "home"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "vanilla"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "quiet"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "args_marker"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-home/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-home/stdout.txt"
            ]
          },
          {
            "key": "file",
            "label": "Run a named R program",
            "doc": "Supply a trusted R source file and leave stdin unused. The example adds 2 and 3 and prints 5. --vanilla and --slave request a clean and quiet run. sum.R contains: cat(sum(c(2L,3L)), \"\\n\", sep=\"\") Read printed output in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "vanilla"
              },
              {
                "input": "quiet"
              },
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "vanilla"
              },
              {
                "input": "quiet"
              },
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a trusted R source file and leave stdin unused. The example adds 2 and 3 and prints 5. --vanilla and --slave request a clean and quiet run. sum.R contains: cat(sum(c(2L,3L)), \"\\n\", sep=\"\") Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vanilla"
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
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sum.R"
                    }
                  }
                ]
              },
              {
                "key": "R-default-file",
                "doc": "Use the same script or expression without the clean-start switch. R also prints its banner and echoes its source. Supply a trusted R source file and leave stdin unused. The example adds 2 and 3 and prints 5. --vanilla and --slave request a clean and quiet run. sum.R contains: cat(sum(c(2L,3L)), \"\\n\", sep=\"\") Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sum.R"
                    }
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
                      "op": "defined",
                      "ref": {
                        "input": "program"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "home"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "args_marker"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/sum.R",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-default-file/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/sum.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-default-file/stdout.txt"
            ]
          },
          {
            "key": "script-args",
            "label": "Pass arguments to a named R program",
            "doc": "Read custom.R and pass two ordered strings after --args. The program counts the trailing values and joins their text. The words 'two words' form a single value. custom.R contains: a <- commandArgs(trailingOnly=TRUE)\ncat(length(a), paste(a,collapse=\"|\"), sep=\"\\t\"); cat(\"\\n\") Read printed output in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "vanilla"
              },
              {
                "input": "quiet"
              },
              {
                "input": "program"
              },
              {
                "input": "args_marker"
              },
              {
                "input": "arguments"
              }
            ],
            "common": [
              {
                "input": "vanilla"
              },
              {
                "input": "quiet"
              },
              {
                "input": "program"
              },
              {
                "input": "args_marker"
              },
              {
                "input": "arguments"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read custom.R and pass two ordered strings after --args. The program counts the trailing values and joins their text. The words 'two words' form a single value. custom.R contains: a <- commandArgs(trailingOnly=TRUE)\ncat(length(a), paste(a,collapse=\"|\"), sep=\"\\t\"); cat(\"\\n\") Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vanilla"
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
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom.R"
                    }
                  },
                  {
                    "ref": {
                      "input": "args_marker"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "arguments"
                    },
                    "value": [
                      "left",
                      "two words"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-script-args",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "program"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "args_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "args_marker"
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
                            "input": "arguments"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "home"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-script-args/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/custom.R"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-script-args/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/custom.R"
            ]
          },
          {
            "key": "expression",
            "label": "Evaluate one R expression",
            "doc": "Supply a trusted expression and leave stdin unused. The example evaluates cat(2L+3L) and writes 5 to stdout without a trailing newline.  Read printed output in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "vanilla"
              },
              {
                "input": "quiet"
              },
              {
                "input": "expression"
              }
            ],
            "common": [
              {
                "input": "vanilla"
              },
              {
                "input": "quiet"
              },
              {
                "input": "expression"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a trusted expression and leave stdin unused. The example evaluates cat(2L+3L) and writes 5 to stdout without a trailing newline.  Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vanilla"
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
                      "input": "expression"
                    },
                    "value": "cat(2L+3L)"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-expression",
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
                            "input": "expression"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "expression"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "home"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "args_marker"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-expression/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-expression/stdout.txt"
            ]
          },
          {
            "key": "stdin",
            "label": "Read an R program from stdin",
            "doc": "Connect a finite stream of trusted R source to the process. The example feeds sum.R and prints 5. --vanilla and --slave avoid an interactive save prompt. sum.R contains: cat(sum(c(2L,3L)), \"\\n\", sep=\"\") Read printed output in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite stream of trusted R source to the actual process. The CWL form records this context. There is no executable stdin binding on this entry."
            },
            "inputs": [
              {
                "input": "vanilla"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "vanilla"
              },
              {
                "input": "quiet"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Connect a finite stream of trusted R source to the process. The example feeds sum.R and prints 5. --vanilla and --slave avoid an interactive save prompt. sum.R contains: cat(sum(c(2L,3L)), \"\\n\", sep=\"\") Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sum.R"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vanilla"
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
                "key": "select-stdin",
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
                                "input": "vanilla"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "vanilla"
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
                                "input": "quiet"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "quiet"
                              },
                              "value": true
                            }
                          ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "home"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "args_marker"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-stdin/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/sum.R"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-stdin/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/sum.R"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read printed results in capture.stdout. A named R script can instead write its own files. R can also echo commands and a banner when a quiet flag is omitted.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed-commands.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Interpreter and script diagnostics go to stderr. An error can leave files already written by that program.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed-commands.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-help/stdout.txt"
            ]
          },
          {
            "key": "query-help",
            "label": "Read the command options",
            "doc": "Read the installed R syntax and switches in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-help/stdout.txt"
            ]
          },
          {
            "key": "query-version",
            "label": "Read the installed tool version",
            "doc": "Read R version 4.6.0 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-version/stdout.txt"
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
      "id": "#r-cmd",
      "class": "CommandLineTool",
      "label": "R command suite",
      "doc": "R CMD alone lists the 18 bundled commands. To read a command's options, place --help after its name. R CMD --help tries to run an executable named --help and exits 127. Select config to inspect a build setting or BATCH to execute a trusted program and retain its transcript.",
      "baseCommand": [
        "taf-bioconductor-bioviz",
        "R",
        "CMD"
      ],
      "inputs": [
        {
          "id": "operation",
          "label": "R command name",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "BATCH",
                "COMPILE",
                "SHLIB",
                "INSTALL",
                "REMOVE",
                "build",
                "check",
                "LINK",
                "Rprof",
                "Rdconv",
                "Rd2pdf",
                "Rd2txt",
                "Stangle",
                "Sweave",
                "Rdiff",
                "config",
                "javareconf",
                "rtags"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1
          },
          "doc": "Purpose: Select a documented R CMD operation.\nValue: One case-sensitive command token from the release menu.\nIf omitted: Bare R CMD prints the R command menu.\nConditions: Give the operation before --help. Use the named help task to inspect accepted files and options.\nExample: Select config to read R's C compiler setting."
        },
        {
          "id": "help",
          "label": "Read a delegate's help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--help"
          },
          "doc": "Purpose: Display help from the chosen R CMD operation.\nValue: A switch taking no value after the command name.\nIf omitted: The selected operation receives its other arguments normally.\nConditions: Specify an operation first. The unqualified R CMD --help exits 127.\nExample: Enable --help after BATCH.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "no_save",
          "label": "Skip saving the BATCH workspace",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--no-save"
          },
          "doc": "Purpose: Start BATCH with a request to omit workspace saving.\nValue: A switch taking no value.\nIf omitted: BATCH ordinarily requests --save and can create .RData.\nConditions: Use for a trusted program in a disposable working directory. A script can also write its own files.\nExample: Enable --no-save for sum.R.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-save"
          }
        },
        {
          "id": "no_restore",
          "label": "Skip restoring a BATCH workspace",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--no-restore"
          },
          "doc": "Purpose: Start BATCH without restoring an earlier workspace.\nValue: A switch taking no value.\nIf omitted: BATCH ordinarily requests --restore.\nConditions: Use with BATCH when earlier session objects should not enter the program.\nExample: Enable --no-restore for the reproducible batch example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-restore"
          }
        },
        {
          "id": "config_variable",
          "label": "Configuration variable",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Print one setting from the build of this R binary.\nValue: One supported case-sensitive R config variable.\nIf omitted: config with no variable prints its usage to stdout and exits 1.\nConditions: Use the config operation. CC reports the C compiler setting rather than the compiler version.\nExample: Use CC for the packaged compiler command."
        },
        {
          "id": "batch_program",
          "label": "R batch source",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Execute a trusted R source file through BATCH.\nValue: One readable R source File.\nIf omitted: The BATCH execution form requires an input program.\nConditions: Place the program after the BATCH flags and before the optional transcript filename.\nExample: Use sum.R to print the value 5."
        },
        {
          "id": "batch_log",
          "label": "Batch transcript path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Send the program's standard output and standard error to a named transcript.\nValue: A relative filename in a new job directory.\nIf omitted: BATCH derives the output name from the input path by removing .R if present and appending .Rout. A lowercase .r remains in the name, for example value.r.Rout.\nConditions: Choose an explicit fresh job-relative .Rout path for collection. Existing files can be replaced. The default derived from a staged input may point outside the working directory.\nExample: Use result.Rout."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The command menu, individual help text and configuration values go to capture.stdout. BATCH places program output in its transcript.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "batch_transcripts",
          "label": "R batch transcripts",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Collect .Rout transcripts in the top-level CWL job directory.",
          "outputBinding": {
            "glob": "*.Rout"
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
          "doc": "The command menu, individual help text and configuration values go to capture.stdout. BATCH places program output in its transcript."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and exit status for a missing or misspelled command."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The 18 documented delegates have individual help examples. Package creation, installation and removal, native linking, document processing and Java reconfiguration switches are available in their own native help. These forms exercise the help paths, config CC and a bounded BATCH run."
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
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-bare/stdout.txt"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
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
                "input": "operation"
              },
              {
                "input": "help"
              },
              {
                "input": "no_save"
              },
              {
                "input": "no_restore"
              },
              {
                "input": "config_variable"
              },
              {
                "input": "batch_program"
              },
              {
                "input": "batch_log"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "menu",
            "label": "List the R command suite",
            "doc": "Leave every argument empty to print the R menu, including all 18 command names, in capture.stdout.",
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
                "doc": "Leave every argument empty to print the R menu, including all 18 command names, in capture.stdout.",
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
                          "input": "operation"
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-bare/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-bare/stdout.txt"
            ]
          },
          {
            "key": "help-BATCH",
            "label": "Read BATCH usage",
            "doc": "Inspect the native syntax to run a named R program in batch mode. Select BATCH followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to run a named R program in batch mode. Select BATCH followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "BATCH"
                  },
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
                "key": "select-help-BATCH",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "BATCH"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-BATCH/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-BATCH/stdout.txt"
            ]
          },
          {
            "key": "help-COMPILE",
            "label": "Read COMPILE usage",
            "doc": "Inspect the native syntax to compile sources for R. Select COMPILE followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to compile sources for R. Select COMPILE followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "COMPILE"
                  },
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
                "key": "select-help-COMPILE",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "COMPILE"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-COMPILE/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-COMPILE/stdout.txt"
            ]
          },
          {
            "key": "help-SHLIB",
            "label": "Read SHLIB usage",
            "doc": "Inspect the native syntax to build an R shared library. Select SHLIB followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to build an R shared library. Select SHLIB followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "SHLIB"
                  },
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
                "key": "select-help-SHLIB",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "SHLIB"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-SHLIB/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-SHLIB/stdout.txt"
            ]
          },
          {
            "key": "help-INSTALL",
            "label": "Read INSTALL usage",
            "doc": "Inspect the native syntax to install an R add-on package. Select INSTALL followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to install an R add-on package. Select INSTALL followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "INSTALL"
                  },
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
                "key": "select-help-INSTALL",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "INSTALL"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-INSTALL/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-INSTALL/stdout.txt"
            ]
          },
          {
            "key": "help-REMOVE",
            "label": "Read REMOVE usage",
            "doc": "Inspect the native syntax to remove an installed R add-on. Select REMOVE followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to remove an installed R add-on. Select REMOVE followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "REMOVE"
                  },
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
                "key": "select-help-REMOVE",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "REMOVE"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-REMOVE/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-REMOVE/stdout.txt"
            ]
          },
          {
            "key": "help-build",
            "label": "Read build usage",
            "doc": "Inspect the native syntax to build a source package. Select build followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to build a source package. Select build followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "build"
                  },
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
                "key": "select-help-build",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "build"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-build/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-build/stdout.txt"
            ]
          },
          {
            "key": "help-check",
            "label": "Read check usage",
            "doc": "Inspect the native syntax to check an R package. Select check followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to check an R package. Select check followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "check"
                  },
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
                "key": "select-help-check",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "check"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-check/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-check/stdout.txt"
            ]
          },
          {
            "key": "help-LINK",
            "label": "Read LINK usage",
            "doc": "Inspect the native syntax to link an executable with the R toolchain. Select LINK followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to link an executable with the R toolchain. Select LINK followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "LINK"
                  },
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
                "key": "select-help-LINK",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "LINK"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-LINK/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-LINK/stdout.txt"
            ]
          },
          {
            "key": "help-Rprof",
            "label": "Read Rprof usage",
            "doc": "Inspect the native syntax to summarize R profiling data. Select Rprof followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to summarize R profiling data. Select Rprof followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "Rprof"
                  },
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
                "key": "select-help-Rprof",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "Rprof"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Rprof/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Rprof/stdout.txt"
            ]
          },
          {
            "key": "help-Rdconv",
            "label": "Read Rdconv usage",
            "doc": "Inspect the native syntax to convert an Rd help file. Select Rdconv followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to convert an Rd help file. Select Rdconv followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "Rdconv"
                  },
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
                "key": "select-help-Rdconv",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "Rdconv"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Rdconv/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Rdconv/stdout.txt"
            ]
          },
          {
            "key": "help-Rd2pdf",
            "label": "Read Rd2pdf usage",
            "doc": "Inspect the native syntax to render Rd documentation to PDF. Select Rd2pdf followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to render Rd documentation to PDF. Select Rd2pdf followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "Rd2pdf"
                  },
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
                "key": "select-help-Rd2pdf",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "Rd2pdf"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Rd2pdf/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Rd2pdf/stdout.txt"
            ]
          },
          {
            "key": "help-Rd2txt",
            "label": "Read Rd2txt usage",
            "doc": "Inspect the native syntax to render Rd help as text. Select Rd2txt followed by --help. No input is required for this query. Read usage in capture.stdout. Rd2txt prints the shared Rdconv usage heading.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to render Rd help as text. Select Rd2txt followed by --help. No input is required for this query. Read usage in capture.stdout. Rd2txt prints the shared Rdconv usage heading.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "Rd2txt"
                  },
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
                "key": "select-help-Rd2txt",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "Rd2txt"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Rd2txt/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Rd2txt/stdout.txt"
            ]
          },
          {
            "key": "help-Stangle",
            "label": "Read Stangle usage",
            "doc": "Inspect the native syntax to extract R code from a vignette. Select Stangle followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to extract R code from a vignette. Select Stangle followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "Stangle"
                  },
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
                "key": "select-help-Stangle",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "Stangle"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Stangle/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Stangle/stdout.txt"
            ]
          },
          {
            "key": "help-Sweave",
            "label": "Read Sweave usage",
            "doc": "Inspect the native syntax to process a vignette. Select Sweave followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to process a vignette. Select Sweave followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "Sweave"
                  },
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
                "key": "select-help-Sweave",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "Sweave"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Sweave/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Sweave/stdout.txt"
            ]
          },
          {
            "key": "help-Rdiff",
            "label": "Read Rdiff usage",
            "doc": "Inspect the native syntax to compare two R output files. Select Rdiff followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to compare two R output files. Select Rdiff followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "Rdiff"
                  },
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
                "key": "select-help-Rdiff",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "Rdiff"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Rdiff/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-Rdiff/stdout.txt"
            ]
          },
          {
            "key": "help-config",
            "label": "Read config usage",
            "doc": "Inspect the native syntax to read R build configuration. Select config followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to read R build configuration. Select config followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "config"
                  },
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
                "key": "select-help-config",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "config"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-config/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-config/stdout.txt"
            ]
          },
          {
            "key": "help-javareconf",
            "label": "Read javareconf usage",
            "doc": "Inspect the native syntax to inspect Java configuration options. Select javareconf followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to inspect Java configuration options. Select javareconf followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "javareconf"
                  },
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
                "key": "select-help-javareconf",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "javareconf"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-javareconf/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-javareconf/stdout.txt"
            ]
          },
          {
            "key": "help-rtags",
            "label": "Read rtags usage",
            "doc": "Inspect the native syntax to create editor tags. Select rtags followed by --help. No input is required for this query. Read usage in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the native syntax to create editor tags. Select rtags followed by --help. No input is required for this query. Read usage in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "rtags"
                  },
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
                "key": "select-help-rtags",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "rtags"
                        }
                      ]
                    },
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-rtags/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-help-rtags/stdout.txt"
            ]
          },
          {
            "key": "config-value",
            "label": "Read an R build setting",
            "doc": "Choose config and enter CC. The packaged ARM64 release writes gcc -std=gnu2x and a newline to capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "config_variable"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "config_variable"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose config and enter CC. The packaged ARM64 release writes gcc -std=gnu2x and a newline to capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "config"
                  },
                  {
                    "ref": {
                      "input": "config_variable"
                    },
                    "value": "CC"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-config-value",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "config"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "config_variable"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "config_variable"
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
                          "input": "no_save"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "no_restore"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "batch_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-config-value/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-config-value/stdout.txt"
            ]
          },
          {
            "key": "batch-program",
            "label": "Run a batch program and retain its transcript",
            "doc": "Provide sum.R and a fresh transcript filename. The test program prints 5. The example disables saving and restoring a workspace. Read the transcript from batch_transcripts. The native command can omit the transcript and derive its path from the input. With the default saving behavior it also creates .RData. An input in a staging directory can put that transcript outside the CWL output. This collection task selects an explicit fresh, job-relative .Rout name.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "operation"
              },
              {
                "input": "no_save"
              },
              {
                "input": "no_restore"
              },
              {
                "input": "batch_program"
              },
              {
                "input": "batch_log"
              }
            ],
            "common": [
              {
                "input": "operation"
              },
              {
                "input": "no_save"
              },
              {
                "input": "no_restore"
              },
              {
                "input": "batch_program"
              },
              {
                "input": "batch_log"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide sum.R and a fresh transcript filename. The test program prints 5. The example disables saving and restoring a workspace. Read the transcript from batch_transcripts. The native command can omit the transcript and derive its path from the input. With the default saving behavior it also creates .RData. An input in a staging directory can put that transcript outside the CWL output. This collection task selects an explicit fresh, job-relative .Rout name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "BATCH"
                  },
                  {
                    "ref": {
                      "input": "no_save"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_restore"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "batch_program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sum.R"
                    }
                  },
                  {
                    "ref": {
                      "input": "batch_log"
                    },
                    "value": "result.Rout"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-batch-program",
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
                            "input": "operation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "operation"
                          },
                          "value": "BATCH"
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "batch_program"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "batch_log"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "batch_log"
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
                        "op": "defined",
                        "ref": {
                          "input": "config_variable"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-batch-program/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/sum.R",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-batch-program/outputs/result.Rout"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "transcript"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-batch-program/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/sum.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-batch-program/outputs/result.Rout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The command menu, individual help text and configuration values go to capture.stdout. BATCH places program output in its transcript.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-bare/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and exit status for a missing or misspelled command.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-bare/stdout.txt"
            ]
          },
          {
            "key": "transcript",
            "label": "BATCH transcript",
            "doc": "An explicit result.Rout receives the program text, the printed 5 and session/timing text. Read it in batch_transcripts. Files outside the working directory or with other suffixes need separate retrieval.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-batch-program/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/sum.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/R-cmd-batch-program/outputs/result.Rout"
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
      "id": "#rscript",
      "class": "CommandLineTool",
      "label": "Run trusted scripts with Rscript",
      "doc": "Use the explicit Rscript command before a script filename. Choose a file, expression or finite stdin program. Rscript reads trailing arguments after the source. The example files and their inputs are supplied as linked evidence. The CWL form describes an externally connected stream for the stdin tasks. Selecting a task or passing a dash does not connect it.",
      "baseCommand": [
        "taf-bioconductor-bioviz",
        "Rscript"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the command options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Display help from the selected installed command.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "version",
          "label": "Read the installed tool version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Display the version of the selected command.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "vanilla",
          "label": "Use a clean R startup",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--vanilla"
          },
          "doc": "Purpose: Combine --no-save, --no-restore, --no-site-file, --no-init-file and --no-environ for this run.\nValue: A switch taking no value.\nIf omitted: Rscript already passes --no-echo and --no-restore; the remaining startup settings follow the environment.\nConditions: Use for an isolated reproducible file or finite input example. It does not determine the contents of a user's script.\nExample: Enable --vanilla before the program.",
          "taffish:cli": {
            "origin": "local",
            "long": "--vanilla"
          }
        },
        {
          "id": "expression",
          "label": "R expression",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Evaluate one trusted R expression as a single argument.\nValue: One expression string.\nIf omitted: The interpreter expects another program source in the execution tasks.\nConditions: Use one argument. The draft5 transport rejects shell-sensitive characters, including the less-than sign in x <- 2L. Use a named R file for those expressions or for multiline source.\nExample: Use cat(2L+3L) to write 5.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "next_expression",
          "label": "Second ordered R expression",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Evaluate a second trusted expression in the same Rscript session.\nValue: One R expression as the second -e argument.\nIf omitted: Only the first expression is evaluated.\nConditions: Give the first -e expression before this one. The second can read variables assigned by the first.\nExample: Set x = 2L first, then cat(x+3L).",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "program",
          "label": "Named R program",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read trusted R source from a local named file.\nValue: One readable File containing complete R source.\nIf omitted: Choose a separate expression or finite program-stream task when there is no named program.\nConditions: Rscript takes the program positionally; R takes -f followed by its path. Pass Rscript explicitly for scripts through this package.\nExample: Use sum.R containing cat(sum(c(2L,3L)), \"\\n\", sep=\"\")."
        },
        {
          "id": "script_stdin",
          "label": "Read Rscript source from a pipe",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Use a finite stream for the Rscript program text.\nValue: Use the literal dash as the program token. Connect the external source separately.\nIf omitted: Rscript requires another program source for file and expression tasks.\nConditions: Provide the R source through a caller that connects the process stdin. A typed dash alone cannot transmit a program.\nExample: Use - and supply sum.R on stdin."
        },
        {
          "id": "input_table",
          "label": "Data file for the example R program",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 13,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Stage the table read by the example script as its first trailing argument.\nValue: One tab-delimited File with id and numeric value columns.\nIf omitted: The table-producing example needs this file.\nConditions: For other trusted scripts, required data formats depend on that program. The ordinary string argument form does not itself stage a File.\nExample: Use points.tsv with sample rows a and b."
        },
        {
          "id": "report",
          "label": "Output filename used by the R program",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 14,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a relative output filename to the example writer.\nValue: One filename in the working directory.\nIf omitted: The example script needs the output filename as its second trailing argument.\nConditions: Choose a new name distinguishable from inputs and capture.stdout. The script may replace an existing file. The text_reports port collects the exact filename when it is report.tsv. Other names or formats require separate retention from the working directory.\nExample: Use report.tsv."
        },
        {
          "id": "arguments",
          "label": "Arguments passed to the R program",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Give ordered trailing character values to the trusted program.\nValue: An array of strings in program order. A value containing spaces is one argument.\nIf omitted: The program sees no trailing arguments.\nConditions: With R use --args before these values. Rscript places them after its named script or stdin selector and passes them directly to commandArgs(trailingOnly=TRUE).\nExample: Use left and two words as two distinct values."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read printed results in capture.stdout. A named R script can instead write its own files. R can also echo commands and a banner when a quiet flag is omitted.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "text_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Example table",
          "doc": "The provided writer produces report.tsv in the job working directory. Other names require separate collection.",
          "outputBinding": {
            "glob": "report.tsv"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "The named-file and expression examples leave stdin unused. For piped program source, connect finite R text to the direct wrapper or a caller that supplies the process stdin. This CWL entry has no executable stdin redirection."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read printed results in capture.stdout. A named R script can instead write its own files. R can also echo commands and a banner when a quiet flag is omitted."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Interpreter and script diagnostics go to stderr. An error can leave files already written by that program."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Advanced startup, workspace, environment, debugging, GUI, memory and encoding controls are described in the bundled help. Arbitrary interactive sessions, user code, filenames and script-created output paths require their own run. These forms cover finite trusted local examples on Linux ARM64.",
          "Rscript also accepts --verbose, --default-packages=LIST, R startup options, further repeated -e expressions or arbitrary trailing arguments. This form supplies two ordered expressions and illustrates staged data with one named writer."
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
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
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
                "input": "vanilla"
              },
              {
                "input": "expression"
              },
              {
                "input": "next_expression"
              },
              {
                "input": "program"
              },
              {
                "input": "script_stdin"
              },
              {
                "input": "input_table"
              },
              {
                "input": "report"
              },
              {
                "input": "arguments"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "second-expression-needs-first",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "expression"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "expression"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Supply the first expression for this ordered second occurrence.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-script-output/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/write.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/points.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-script-output/outputs/report.tsv"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "next_expression"
              }
            }
          },
          {
            "key": "stdin-dash",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "script_stdin"
              },
              "value": "-"
            },
            "doc": "Select the literal dash to read Rscript source from stdin.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-script-output/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/write.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/points.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-script-output/outputs/report.tsv"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "script_stdin"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the command options",
            "doc": "Display help from the selected installed command. Read the installed Rscript syntax and switches in capture.stdout.",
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
                "doc": "Display help from the selected installed command. Read the installed Rscript syntax and switches in capture.stdout.",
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
                          "input": "vanilla"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "script_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "report"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-help",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read the installed tool version",
            "doc": "Display the version of the selected command. Read R version 4.6.0 in capture.stdout.",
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
                "doc": "Display the version of the selected command. Read R version 4.6.0 in capture.stdout.",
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
                          "input": "vanilla"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "script_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "report"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-version/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-version",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-version/stdout.txt"
            ]
          },
          {
            "key": "file",
            "label": "Run a named Rscript program",
            "doc": "Select Rscript explicitly and give a trusted source File. The example uses sum.R to write 5. The package's command mode also applies after a wrapper -- when a bare script path is the first word. sum.R contains: cat(sum(c(2L,3L)), \"\\n\", sep=\"\") Read printed output in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "vanilla"
              },
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "vanilla"
              },
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select Rscript explicitly and give a trusted source File. The example uses sum.R to write 5. The package's command mode also applies after a wrapper -- when a bare script path is the first word. sum.R contains: cat(sum(c(2L,3L)), \"\\n\", sep=\"\") Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vanilla"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sum.R"
                    }
                  }
                ]
              },
              {
                "key": "Rscript-default-file",
                "doc": "Use the same script or expression without the clean-start switch. Select Rscript explicitly and give a trusted source File. The example uses sum.R to write 5. The package's command mode also applies after a wrapper -- when a bare script path is the first word. sum.R contains: cat(sum(c(2L,3L)), \"\\n\", sep=\"\") Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sum.R"
                    }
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
                      "op": "defined",
                      "ref": {
                        "input": "program"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "script_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "report"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/sum.R",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-default-file/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/sum.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-default-file/stdout.txt"
            ]
          },
          {
            "key": "args",
            "label": "Pass trailing values to Rscript",
            "doc": "Give a named trusted script followed by its argument values. Rscript passes them in order to commandArgs(trailingOnly=TRUE). This example reads two values and keeps the embedded space in 'two words'. custom.R contains: a <- commandArgs(trailingOnly=TRUE)\ncat(length(a), paste(a,collapse=\"|\"), sep=\"\\t\"); cat(\"\\n\") Read printed output in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "vanilla"
              },
              {
                "input": "program"
              },
              {
                "input": "arguments"
              }
            ],
            "common": [
              {
                "input": "vanilla"
              },
              {
                "input": "program"
              },
              {
                "input": "arguments"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a named trusted script followed by its argument values. Rscript passes them in order to commandArgs(trailingOnly=TRUE). This example reads two values and keeps the embedded space in 'two words'. custom.R contains: a <- commandArgs(trailingOnly=TRUE)\ncat(length(a), paste(a,collapse=\"|\"), sep=\"\\t\"); cat(\"\\n\") Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vanilla"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom.R"
                    }
                  },
                  {
                    "ref": {
                      "input": "arguments"
                    },
                    "value": [
                      "left",
                      "two words"
                    ]
                  }
                ]
              },
              {
                "key": "Rscript-default-args",
                "doc": "Use the same script or expression without the clean-start switch. Give a named trusted script followed by its argument values. Rscript passes them in order to commandArgs(trailingOnly=TRUE). This example reads two values and keeps the embedded space in 'two words'. custom.R contains: a <- commandArgs(trailingOnly=TRUE)\ncat(length(a), paste(a,collapse=\"|\"), sep=\"\\t\"); cat(\"\\n\") Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom.R"
                    }
                  },
                  {
                    "ref": {
                      "input": "arguments"
                    },
                    "value": [
                      "left",
                      "two words"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-args",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "program"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "arguments"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "script_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "report"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-args/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/custom.R",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-default-args/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-args/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/custom.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-default-args/stdout.txt"
            ]
          },
          {
            "key": "expression",
            "label": "Evaluate one expression with Rscript",
            "doc": "Select the expression input. cat(2L+3L) writes 5 to stdout. Use a single argument for the expression, or prepare a trusted script file.  Read printed output in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "vanilla"
              },
              {
                "input": "expression"
              }
            ],
            "common": [
              {
                "input": "vanilla"
              },
              {
                "input": "expression"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the expression input. cat(2L+3L) writes 5 to stdout. Use a single argument for the expression, or prepare a trusted script file.  Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vanilla"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "expression"
                    },
                    "value": "cat(2L+3L)"
                  }
                ]
              },
              {
                "key": "Rscript-default-expression",
                "doc": "Use the same script or expression without the clean-start switch. Select the expression input. cat(2L+3L) writes 5 to stdout. Use a single argument for the expression, or prepare a trusted script file.  Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "expression"
                    },
                    "value": "cat(2L+3L)"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-expression",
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
                            "input": "expression"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "expression"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "script_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "report"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-expression/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-default-expression/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-expression/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-default-expression/stdout.txt"
            ]
          },
          {
            "key": "stdin",
            "label": "Run finite Rscript source from a pipe",
            "doc": "Give the dash as the program position and connect a finite stream of trusted R source. The supplied sum.R prints 5. sum.R contains: cat(sum(c(2L,3L)), \"\\n\", sep=\"\") Read printed output in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite stream of trusted R source to the actual process. The CWL form records this context. There is no executable stdin binding on this entry."
            },
            "inputs": [
              {
                "input": "vanilla"
              },
              {
                "input": "script_stdin"
              }
            ],
            "common": [
              {
                "input": "vanilla"
              },
              {
                "input": "script_stdin"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the dash as the program position and connect a finite stream of trusted R source. The supplied sum.R prints 5. sum.R contains: cat(sum(c(2L,3L)), \"\\n\", sep=\"\") Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sum.R"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vanilla"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "script_stdin"
                    },
                    "value": "-"
                  }
                ]
              },
              {
                "key": "Rscript-default-stdin",
                "doc": "Use the same script or expression without the clean-start switch. Give the dash as the program position and connect a finite stream of trusted R source. The supplied sum.R prints 5. sum.R contains: cat(sum(c(2L,3L)), \"\\n\", sep=\"\") Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sum.R"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "script_stdin"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdin",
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
                            "input": "script_stdin"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "script_stdin"
                          },
                          "value": "-"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "report"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-stdin/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/sum.R",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-default-stdin/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-stdin/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/sum.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-default-stdin/stdout.txt"
            ]
          },
          {
            "key": "stdin-args",
            "label": "Pass arguments to a piped Rscript program",
            "doc": "Supply the program through finite stdin and put the ordered character values after the dash. The example program reads left and right as two separate values. custom.R contains: a <- commandArgs(trailingOnly=TRUE)\ncat(length(a), paste(a,collapse=\"|\"), sep=\"\\t\"); cat(\"\\n\") Read printed output in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite stream of trusted R source to the actual process. The CWL form records this context. There is no executable stdin binding on this entry."
            },
            "inputs": [
              {
                "input": "vanilla"
              },
              {
                "input": "script_stdin"
              },
              {
                "input": "arguments"
              }
            ],
            "common": [
              {
                "input": "vanilla"
              },
              {
                "input": "script_stdin"
              },
              {
                "input": "arguments"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the program through finite stdin and put the ordered character values after the dash. The example program reads left and right as two separate values. custom.R contains: a <- commandArgs(trailingOnly=TRUE)\ncat(length(a), paste(a,collapse=\"|\"), sep=\"\\t\"); cat(\"\\n\") Read printed output in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "custom.R"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vanilla"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "script_stdin"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "arguments"
                    },
                    "value": [
                      "left",
                      "right"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdin-args",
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
                            "input": "script_stdin"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "script_stdin"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "arguments"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "report"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-stdin-args/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/custom.R"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-stdin-args/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/custom.R"
            ]
          },
          {
            "key": "script-output",
            "label": "Write a table with a named R script",
            "doc": "Stage write.R and the tab-separated points.tsv, then choose a fresh relative output report.tsv. The program doubles each value and writes id and doubled columns. Read report.tsv from the text_reports port. The program writes no data to stdout. write.R contains: a <- commandArgs(trailingOnly=TRUE)\nx <- read.delim(a[1], check.names=FALSE)\nwrite.table(data.frame(id=x$id, doubled=2*x$value),file=a[2],sep=\"\\t\",row.names=FALSE,quote=FALSE)",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "vanilla"
              },
              {
                "input": "program"
              },
              {
                "input": "input_table"
              },
              {
                "input": "report"
              }
            ],
            "common": [
              {
                "input": "vanilla"
              },
              {
                "input": "program"
              },
              {
                "input": "input_table"
              },
              {
                "input": "report"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stage write.R and the tab-separated points.tsv, then choose a fresh relative output report.tsv. The program doubles each value and writes id and doubled columns. Read report.tsv from the text_reports port. The program writes no data to stdout. write.R contains: a <- commandArgs(trailingOnly=TRUE)\nx <- read.delim(a[1], check.names=FALSE)\nwrite.table(data.frame(id=x$id, doubled=2*x$value),file=a[2],sep=\"\\t\",row.names=FALSE,quote=FALSE)",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vanilla"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "write.R"
                    }
                  },
                  {
                    "ref": {
                      "input": "input_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "points.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "report.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-script-output",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "program"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_table"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "report"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "report"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_expression"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "script_stdin"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-script-output/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/write.R",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/points.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-script-output/outputs/report.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-script-output/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/write.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/points.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-script-output/outputs/report.tsv"
            ]
          },
          {
            "key": "repeat-expressions",
            "label": "Evaluate two ordered R expressions",
            "doc": "The first -e assigns 2 to x. The second adds 3 and writes 5 with no newline to capture.stdout. Give x = 2L as the first expression. The fixed CWL encoder rejects the less-than character in the native x <- 2L spelling. Put expressions containing such characters in a named R file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "expression"
              },
              {
                "input": "next_expression"
              },
              {
                "input": "vanilla"
              }
            ],
            "common": [
              {
                "input": "expression"
              },
              {
                "input": "next_expression"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The first -e assigns 2 to x. The second adds 3 and writes 5 with no newline to capture.stdout. Give x = 2L as the first expression. The fixed CWL encoder rejects the less-than character in the native x <- 2L spelling. Put expressions containing such characters in a named R file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "expression"
                    },
                    "value": "x = 2L"
                  },
                  {
                    "ref": {
                      "input": "next_expression"
                    },
                    "value": "cat(x+3L)"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-repeat-expressions",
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
                            "input": "expression"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "expression"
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
                            "input": "next_expression"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "next_expression"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "script_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_table"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "report"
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
                              "input": "arguments"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-ordered-assign/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-ordered-assign/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read printed results in capture.stdout. A named R script can instead write its own files. R can also echo commands and a banner when a quiet flag is omitted.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed-commands.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Interpreter and script diagnostics go to stderr. An error can leave files already written by that program.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed-commands.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-help/stdout.txt"
            ]
          },
          {
            "key": "query-help",
            "label": "Read the command options",
            "doc": "Read the installed Rscript syntax and switches in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-help/stdout.txt"
            ]
          },
          {
            "key": "query-version",
            "label": "Read the installed tool version",
            "doc": "Read R version 4.6.0 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-version/stdout.txt"
            ]
          },
          {
            "key": "report-file",
            "label": "Table written by the example",
            "doc": "write.R reads points.tsv and writes report.tsv with id and doubled columns. This example replaces the named output if it exists. The text_reports port collects report.tsv. Arbitrary R programs can produce other files.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-script-output/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/write.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/points.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/Rscript-script-output/outputs/report.tsv"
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
      "id": "#runtime-info",
      "class": "CommandLineTool",
      "label": "List packaged R and plotting library versions",
      "doc": "Invoke bioviz-runtime-info by itself to read the component/version table. It computes the versions of this R runtime and the named packages at invocation time. The checked result matches the installed runtime-versions.tsv. Additional arguments including --help produced the same table. This r2 entry has no parameter.",
      "baseCommand": [
        "taf-bioconductor-bioviz",
        "bioviz-runtime-info"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "capture.stdout contains a TSV header and 20 component/version rows, including R 4.6.0, Bioconductor 3.23, bioviz-cli 0.2.0 and ggtree 4.2.0.",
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
          "doc": "capture.stdout contains a TSV header and 20 component/version rows, including R 4.6.0, Bioconductor 3.23, bioviz-cli 0.2.0 and ggtree 4.2.0."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The tested query completed with empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "The installed shell helper forwards arguments to an R script that computes runtime versions and never parses those arguments. Its observed bare and --help reports match the packaged TSV.",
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
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_runtime_info.R"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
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
            "key": "list",
            "label": "List component versions",
            "doc": "Give no inputs and leave stdin unused. Read 20 component/version rows in capture.stdout.",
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
                "doc": "Give no inputs and leave stdin unused. Read 20 component/version rows in capture.stdout.",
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
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/info/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_runtime_info.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/runtime-versions.tsv"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "capture.stdout contains a TSV header and 20 component/version rows, including R 4.6.0, Bioconductor 3.23, bioviz-cli 0.2.0 and ggtree 4.2.0.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_runtime_info.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/info/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The tested query completed with empty stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_runtime_info.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/info/stdout.txt"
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
      "id": "#tree",
      "class": "CommandLineTool",
      "label": "Plot one named Newick tree",
      "doc": "A first plot needs one named Newick tree with tip labels and a new or empty output directory. The default journal style uses sized labels, calculated margins and an eligible branch-length scale. It writes three graphics plus five run records. Match metadata using original labels. Rename an ordinary data column called node before plotting to avoid wrong placement on the tree. Check that the legend leaves each label readable on the rendered figure. For a distance scale, verify the original length of every edge. Compare metadata_matched_tips and metadata_unmatched_tips in tree_plot_summary.tsv with the rows in tree_tip_annotations.tsv. Use output_files to identify graphics from this run. The native helper creates output directories before some input errors.",
      "baseCommand": [
        "taf-bioconductor-bioviz",
        "bioviz-tree"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the command options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Display help from the selected installed command.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the installed tool version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Display the version of the selected command.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "tree",
          "label": "Input Newick tree",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--tree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the tree to draw.\nValue: One named text File containing exactly one Newick tree with tip names. A dash is read as the filename -; use a named File.\nIf omitted: The plot helper prints usage and exits 2.\nConditions: Use the original tip names as parsed by this release. A Newick tip written as 'North ridge' retained its quote characters and did not match the unquoted table cell North ridge. Use an unannotated run and inspect the label column of tree_tip_annotations.tsv before joining. For a branch-length scale, verify that each edge in the source tree has a length. A tree missing one length silently produced a scale in the fixed release. The helper draws the supplied tree.\nExample: Use tiny.nwk with tips tipA, tipB and tipC.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tree"
          }
        },
        {
          "id": "outdir",
          "label": "Plot output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the plots, annotation table and run records into a dedicated directory.\nValue: A directory path. For CWL collection use a relative directory below the job working directory.\nIf omitted: Plotting requires this path. Help and version queries do not create a run directory.\nConditions: Choose a new or empty directory. The native helper creates parents and can create the directory before a later input error. For an existing populated directory see --force.\nExample: Use plots for a single-level output, or nested/figures for two levels. The CWL ports collect the eight known filenames at these depths.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          }
        },
        {
          "id": "metadata",
          "label": "Tip metadata table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--metadata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Join metadata onto tip records using their original tree labels.\nValue: One TSV or CSV File with column headings and a unique original-ID column.\nIf omitted: The helper still builds a tip annotation table using the original labels and any label map.\nConditions: Unmatched tips retain missing joined values. Rows absent from the tree add no tips. fread may convert an all-numeric ID column containing 001 or 002 to integers before matching. Check metadata_matched_tips and the per-tip annotation rows. Rename a non-ID data column called node, for example to node_info, before plotting. The renderer can otherwise attach text and colours to different tips even with the expected TSV and counts. Use distinct headings after metadata_ prefixing. The plotting engine also uses x internally. A data column x selected for colouring failed during rendering; an informative name like trait_x worked.\nExample: Use metadata.tsv containing sample, group and label.",
          "taffish:cli": {
            "origin": "local",
            "long": "--metadata"
          }
        },
        {
          "id": "label_map",
          "label": "Display-label map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--label-map",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Replace matching original tip labels in the displayed tree and annotation table.\nValue: One TSV or CSV File with source-ID and display-text columns.\nIf omitted: The initial display labels are the original tree tip labels.\nConditions: Source IDs must be unique. fread can strip leading zeros from an all-numeric source or display column before conversion to text. In the controls 001 failed to match a tree tip named 001, and a numeric display value 001 became 1. A present but blank map value can erase visible tip text; the tested NA cell retained the original label. Inspect original and display labels in the output table. A later label-column selection can replace mapped text.\nExample: Use map.csv with sequence_id and label.",
          "taffish:cli": {
            "origin": "local",
            "long": "--label-map"
          }
        },
        {
          "id": "layout",
          "label": "Tree layout",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "rectangular",
                "circular",
                "fan"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--layout"
          },
          "doc": "Purpose: Choose how to draw the supplied tree.\nValue: Choose rectangular, circular or fan.\nIf omitted: The helper uses rectangular.\nConditions: Labels follow individual tips by default. Use --label-align guide to request aligned labels. The auto scale bar applies only to a rectangular tree with branch lengths. For an incomplete set of branch lengths, a visible scale can reflect topology-based spacing. Check the original Newick and plotted distances before interpreting it.\nExample: Use circular for a radial arrangement.",
          "taffish:cli": {
            "origin": "local",
            "long": "--layout"
          }
        },
        {
          "id": "formats",
          "label": "Requested graphic formats",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--formats",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the plot files that the helper should write.\nValue: Give one or more of pdf, png and svg as one comma-separated argument. Native parsing accepts repeated names.\nIf omitted: The helper writes PDF, PNG and SVG.\nConditions: The parser trims and deduplicates components. An empty string fails. Commas alone can return success with five supporting files and no plot. Choose a named format when a graphic is required. Check output_files after a forced rerun for the current plots.\nExample: Use png,svg for a raster and a vector plot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--formats"
          }
        },
        {
          "id": "metadata_id",
          "label": "Original-ID column in metadata",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--metadata-id-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the metadata column used to match original tip labels.\nValue: One exact, case-sensitive existing column name.\nIf omitted: The helper selects the first available candidate in sample, sample_id, id, sequence_id, tip, tip_label, label order, then falls back to column one.\nConditions: Supply --metadata. With only --metadata-id-column, the r2 parser can try to open the column name as a file. Duplicate keys are rejected across the whole table.\nExample: Use key for custom.csv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--metadata-id-column"
          }
        },
        {
          "id": "map_from",
          "label": "Original-ID column in the label map",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--label-map-from",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose which map column contains original tree identifiers.\nValue: One exact column name present in the mapping table.\nIf omitted: The helper tries sequence_id, id, tip, tip_label, old_id, from in that order, then falls back to the first column.\nConditions: Supply --label-map. With this selector alone the r2 parser can open its value as a filename. Both selectors together without a map were ignored. Source keys must be unique. Numeric-looking IDs can lose leading zeros during table parsing.\nExample: Use source_key for custom-map.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--label-map-from"
          }
        },
        {
          "id": "map_to",
          "label": "Display column in the label map",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--label-map-to",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the map column containing the replacement display text.\nValue: One exact column name present in the mapping table.\nIf omitted: The helper tries label, display_label, name, sample, new_id, to in that order, then falls back to the second column.\nConditions: Supply --label-map. With this selector alone the r2 parser can open its value as a filename. Both selectors together without a map were ignored. The helper converts parsed display values to text. An all-numeric column containing 001, 002 and 003 produced 1, 2 and 3.\nExample: Use destination for custom-map.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--label-map-to"
          }
        },
        {
          "id": "label_column",
          "label": "Display labels from an annotation column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--label-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: After the join and optional map, substitute nonempty nonmissing labels from this column.\nValue: An exact name in the assembled annotation table. Original label and display_label are built in.\nIf omitted: The map-derived label or original label stays in place.\nConditions: The metadata ID is excluded from appended columns. The helper adds metadata_ once when a name already exists. With both label and metadata_label in the source a column may be overwritten, depending on column order. Use distinct names and inspect the actual tree_tip_annotations.tsv header. Rename a non-ID node column before plotting and check labels at their tip positions.\nExample: Use metadata_label for the label column supplied by metadata.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--label-column"
          }
        },
        {
          "id": "color_by",
          "label": "Column for tip colours",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--color-by",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Map an annotation column to the colour of tip points.\nValue: An exact column name in the assembled annotation table.\nIf omitted: Without a colour column, the style and point size determine whether uncoloured tip points are drawn.\nConditions: A joined table can provide a group column. The built-in label is also available. Numeric data use a continuous viridis scale. Discrete groups use Dark2, which supports at most eight colours; ten matched groups produced a warning and two omitted points with exit 0. Check plotted points separately from matched tip positions. In an eleven-tip example one matched row lacked a colour value and one tip lacked a matching row. Both points were grey. Nine populated categories gave eight coloured points. Numeric colours gave nine coloured points. A missing column name stops the run. A non-ID metadata column named node can redirect the plotted annotation attachment. Rename it before plotting and check colours against the tip labels and annotation table. For a data field x this release failed in the plotting layer; renaming it to trait_x worked. A partial SVG can remain after that error.\nExample: Use group with metadata.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--color-by"
          }
        },
        {
          "id": "title",
          "label": "Plot title",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--title",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Draw a centred title above the tree.\nValue: One text value. A blank title does not add title text.\nIf omitted: The helper draws the tree without adding a title.\nConditions: Pass the full title as a single value. The native r2 parser also appends leftover positional words when --title is present, so a stray operand can become part of the caption. Check the final title in the summary and manifest.\nExample: Use Three example tips.",
          "taffish:cli": {
            "origin": "local",
            "long": "--title"
          }
        },
        {
          "id": "width",
          "label": "Graphic width in inches",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--width"
          },
          "doc": "Purpose: Set the width passed to the graphics device.\nValue: A positive number of inches for a visible plot.\nIf omitted: The helper calculates width from layout and the maximum display-label character width. Rectangular width ranges from 8 to 18 inches and radial width from 8.5 to 18 inches when omitted.\nConditions: Together with height and dpi this sets PNG pixels. The r2 rectangular layout disables panel clipping and supplies a right margin. In the 4 by 3 inch example all three label spans were horizontally within the SVG viewport. The legend covered the last 19.19 points of Beta from table. Widening that page to 8 inches left a 16.27 point gap. A hidden long display label can still increase the automatic width. Inspect your rendered figure.\nExample: Use 4 inches with 72 dpi for 288 pixels.",
          "taffish:cli": {
            "origin": "local",
            "long": "--width"
          }
        },
        {
          "id": "height",
          "label": "Graphic height in inches",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--height"
          },
          "doc": "Purpose: Set the height passed to the graphics device.\nValue: A positive number of inches for a visible plot.\nIf omitted: The rectangular default is calculated from the number of tips and is clamped to 4.8–18 inches. Circular and fan layouts use the effective width clamped to 8.5–18 inches.\nConditions: Use together with width for known dimensions. For PNG multiply inches by the requested dpi.\nExample: Use 3 inches with 72 dpi for 216 pixels.",
          "taffish:cli": {
            "origin": "local",
            "long": "--height"
          }
        },
        {
          "id": "dpi",
          "label": "PNG resolution",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--dpi"
          },
          "doc": "Purpose: Set the raster resolution for the PNG device.\nValue: A positive integer in pixels per inch for the illustrated PNG.\nIf omitted: The helper uses 300 for PNG.\nConditions: The helper passes dpi to its PNG save call. PDF and SVG use physical dimensions.\nExample: Use 72 with a 4 by 3 inch test plot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dpi"
          }
        },
        {
          "id": "tip_size",
          "label": "Tip label text size",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--tip-label-size"
          },
          "doc": "Purpose: Change the size passed to the tip label layer.\nValue: A numeric ggtree text size.\nIf omitted: The helper chooses a size by layout and tip count. On a rectangular tree of up to 35 tips it uses 2.8. For circular or fan layouts at that count it uses 1.6. Size decreases above 35, 60 and 90 tips.\nConditions: This sets the drawn label size. When the physical page is small, inspect the actual position and width of long labels after r2 applies margins and padding. Check the rendered figure and compare it to the annotation table.\nExample: Use 2 for a compact fan plot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tip-label-size"
          }
        },
        {
          "id": "point_size",
          "label": "Tip point size",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--point-size"
          },
          "doc": "Purpose: Change the size passed to the point layer.\nValue: A numeric ggtree marker size.\nIf omitted: Classic uses 1.25. Journal and minimal use 1.7 when a colour column is selected and 0 otherwise.\nConditions: With a colour column, size applies to the same tip markers. The manifest parameters include the effective point_size. A zero size on an uncoloured tree omits the point layer. With a colour column selected, size zero still yielded circles of radius 0.35 in the tested SVG.\nExample: Use 3 for circular layout.",
          "taffish:cli": {
            "origin": "local",
            "long": "--point-size"
          }
        },
        {
          "id": "hide_labels",
          "label": "Hide tip text in the graphic",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--hide-tip-labels"
          },
          "doc": "Purpose: Skip drawing the tip-label layer while retaining its annotation data.\nValue: A switch with no following value.\nIf omitted: The helper draws the tip text.\nConditions: Hidden names still contribute to automatic figure width. A long name gave 16.24 inches compared with 8 inches for short names on the same topology. The annotation table is written even when labels are hidden. Inspect it to check original IDs and display values.\nExample: Enable --hide-tip-labels for the circular PNG.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hide-tip-labels"
          }
        },
        {
          "id": "force",
          "label": "Reuse a populated output directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--force"
          },
          "doc": "Purpose: Allow the native helper to overwrite its own named results in the chosen directory.\nValue: A switch with no following value.\nIf omitted: A nonempty destination, including one with a hidden file, is rejected.\nConditions: Use a directory dedicated to this analysis. Old files with other names or unrequested plot extensions may remain and the plot_files port can collect an old tree.png. Read output_files in tree_plot_summary.tsv to identify graphics generated in the current run.\nExample: Enable --force when deliberately refreshing a known plots directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force"
          }
        },
        {
          "id": "style",
          "label": "Figure style",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "journal",
                "classic",
                "minimal"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--style"
          },
          "doc": "Purpose: Select the bundle of colours, line thickness, title defaults and default tip point size.\nValue: Choose journal for the publication style, classic for heavier ink, or minimal for finer branches.\nIf omitted: The helper selects journal.\nConditions: Explicit branch colour, line width, label colour or point size overrides the corresponding style value. Compare the SVG and the run manifest.\nExample: Use classic and guide alignment for the example with dotted guides.",
          "taffish:cli": {
            "origin": "local",
            "long": "--style"
          }
        },
        {
          "id": "align",
          "label": "Tip label alignment",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "none",
                "guide"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--label-align"
          },
          "doc": "Purpose: Choose how tip labels are positioned relative to their branches.\nValue: none leaves each label at its tip; guide aligns labels using dotted guides.\nIf omitted: The helper uses none.\nConditions: This applies when tip labels are shown. The native code passes the alignment request to the plotting package. The rectangular guide example uses tips at different distances for a visible guide.\nExample: Use guide to request alignment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--label-align"
          }
        },
        {
          "id": "transform",
          "label": "Format display labels",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "none",
                "pretty"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--label-transform"
          },
          "doc": "Purpose: Change the final display text after the label map and metadata override are applied.\nValue: Choose none to keep the joined text or pretty to replace underscores with spaces, vertical bars with spaced slashes and runs of whitespace with one space.\nIf omitted: No display transformation is applied.\nConditions: The original label column stays available for matching. The transformed string is also written to display_label in tree_tip_annotations.tsv. Two distinct tips can acquire the same display label. Colouring by display_label merges them into the same category. Use label to colour by original ID.\nExample: Use pretty to display North__ridge|West as North ridge / West.",
          "taffish:cli": {
            "origin": "local",
            "long": "--label-transform"
          }
        },
        {
          "id": "offset",
          "label": "Label distance from the tree tip",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--label-offset"
          },
          "doc": "Purpose: Move displayed tip text horizontally in tree branch-length units.\nValue: A number in units of the plotted tree's x axis.\nIf omitted: For visible labels the default is 0.012 times the x range in rectangular layout and 0.018 times the range in circular or fan layout.\nConditions: When labels are hidden it writes the text NA for the effective offset in manifest parameters. Confirm the physical appearance on the returned figure.\nExample: Use 0.08 on the supplied tree.",
          "taffish:cli": {
            "origin": "local",
            "long": "--label-offset"
          }
        },
        {
          "id": "padding",
          "label": "Extra horizontal drawing space",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--right-padding"
          },
          "doc": "Purpose: Expand the tree's data range to leave room on the right of a drawn label.\nValue: A number in units of the plotted tree's x axis.\nIf omitted: For a rectangular plot the helper uses the larger of 0.08 times the x range and 0.007 times the range times maximum display-label width in characters. Radial layouts use 0.08 times the range.\nConditions: This is distinct from the figure's physical width and the extra plot margin. Hidden labels skip the expansion, and manifest parameters record the text NA for right_padding. Inspect SVG for actual placement.\nExample: Use 0.9 in the custom style example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--right-padding"
          }
        },
        {
          "id": "scale",
          "label": "Branch-length scale bar",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "auto",
                "none"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--scale-bar"
          },
          "doc": "Purpose: Choose whether the helper attempts to draw a branch-length scale.\nValue: auto attempts a scale on a rectangular tree with branch lengths; none disables it.\nIf omitted: The helper uses auto.\nConditions: Circular and fan layouts and trees with every branch length omitted do not draw the scale. With one edge length missing, the fixed release positioned tips by topology and still drew a 0.5 scale without warning. Multiplying all supplied lengths by 100 left that scale at 0.5. The fully specified control changed from 0.2 to 20. Check that each source edge carries a length before interpreting distances. The summary's scale_bar records the requested mode. Check scale_bar_width and scale_bar_label and the graphic for evidence that a bar was drawn. With explicit all-zero branch lengths the helper substitutes a horizontal range of one and can label a scale 0.2. Check the source tree before interpreting the scale.\nExample: Use none for a branchless tree or compact picture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scale-bar"
          }
        },
        {
          "id": "scale_width",
          "label": "Scale bar length",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--scale-bar-width"
          },
          "doc": "Purpose: Set the displayed length in the data units of the original branch lengths.\nValue: A finite positive number to draw the bar when the layout permits it.\nIf omitted: An eligible bar uses a rounded width near one fifth of the horizontal range.\nConditions: The helper draws no bar at zero or negative width, or when the mode or layout disables it or all branch lengths are omitted. Some missing lengths can still yield a visible scale. Read the effective scale_bar_width in the summary.\nExample: Use 1.25 in the rectangular scale example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scale-bar-width"
          }
        },
        {
          "id": "scale_label",
          "label": "Scale bar caption",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--scale-bar-label",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write custom text above a scale bar that is actually drawn.\nValue: One text argument. The caller supplies any meaningful units.\nIf omitted: The helper formats the effective width to two significant digits for the caption.\nConditions: A text caption cannot enable a disabled bar. The helper does not infer the units of the supplied tree.\nExample: Use 1.25 units with width 1.25.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scale-bar-label"
          }
        },
        {
          "id": "branch_width",
          "label": "Branch stroke width",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--branch-line-width"
          },
          "doc": "Purpose: Set the line width passed to the tree geometry.\nValue: A numeric ggplot2 line width.\nIf omitted: The defaults are 0.45 in journal, 0.55 in classic and 0.35 in minimal.\nConditions: This affects branches; scale-bar strokes are drawn separately. Read branch_line_width in the recorded parameters.\nExample: Use 0.8 for the custom branch strokes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--branch-line-width"
          }
        },
        {
          "id": "branch_colour",
          "label": "Branch colour",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--branch-color",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the stroke colour of branches and any uncoloured tip points.\nValue: One valid R colour name or hex colour such as #225588.\nIf omitted: The style supplies #26323F for journal, #111111 for classic, or #374151 for minimal.\nConditions: Use the full colour string as one argument. An invalid colour can fail during rendering after creating the output directory.\nExample: Use #225588 in the example's SVG.",
          "taffish:cli": {
            "origin": "local",
            "long": "--branch-color"
          }
        },
        {
          "id": "label_colour",
          "label": "Tip text colour",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--tip-label-color",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the drawing colour of tip labels.\nValue: One valid R colour name or hex colour such as #772233.\nIf omitted: Classic uses #111111. Journal and minimal use #111827.\nConditions: Labels must be shown for this colour to appear. The native command_args records the explicit colour choice.\nExample: Use #772233 for the custom label colour.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tip-label-color"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The plot tasks normally leave capture.stdout empty. Help, version and missing required options print to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "plot_files",
          "label": "Plot graphics",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "PDF and SVG use the requested physical dimensions. PNG uses width and height in inches times dpi. The helper writes one graphic per distinct requested format and the default is all three. Rectangular r2 figures use extra right margin and turn panel clipping off. The legend can cover labels inside the page. It overlaps the end of Beta from table in the 4 by 3 inch example. The same example at 8 by 3 inches leaves the label clear. On a forced rerun an old unrequested tree.png can match the collection. Check output_files in the summary.",
          "outputBinding": {
            "glob": [
              "*/tree.pdf",
              "*/*/tree.pdf",
              "*/tree.png",
              "*/*/tree.png",
              "*/tree.svg",
              "*/*/tree.svg"
            ]
          }
        },
        {
          "id": "annotations",
          "label": "Original IDs and joined labels",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Each tip has an original label and a display_label followed by available joined columns. NA marks a missing value. Match statistics count tip positions, so a repeated tip ID can count twice. Use this table to check each join. A non-ID metadata column named node can make ggtree attach rows to different plotted tips even when counts and this table are correct. Renaming it to node_info restored the expected labels in the control. Check individual labelled tip positions in the graphic.",
          "outputBinding": {
            "glob": [
              "*/tree_tip_annotations.tsv",
              "*/*/tree_tip_annotations.tsv"
            ]
          }
        },
        {
          "id": "summary_table",
          "label": "Run counts and current plot names",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The metric/value table includes tip_count, internal_node_count, input row counts, matched tip positions, a comma-separated list of unmatched tips, layout, style, label_align, label_transform, scale_bar, effective bar width and text, title, physical plot dimensions, formats and output_files. The unmatched field contains tip names. With no metadata input it lists all tips. Matched tips may have missing colour values. Check the actual SVG, stderr and source edge lengths when interpreting colours or a scale bar.",
          "outputBinding": {
            "glob": [
              "*/tree_plot_summary.tsv",
              "*/*/tree_plot_summary.tsv"
            ]
          }
        },
        {
          "id": "run_records",
          "label": "Versions, run arguments and R session",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "versions.tsv lists components and versions. run.manifest.json records command_args, input paths, plot names, parameters, UTC time, runtime and counts. The parameters record effective plot size, point and tip-label sizes, offset, padding and scale settings. Explicit colour arguments remain visible in command_args. A single name in a JSON list may be written as a scalar. When labels are hidden, effective offset and padding are the text NA. When no scale bar is drawn its manifest values are empty objects; the corresponding summary TSV cells read NA. sessionInfo.txt describes the R session.",
          "outputBinding": {
            "glob": [
              "*/versions.tsv",
              "*/*/versions.tsv",
              "*/run.manifest.json",
              "*/*/run.manifest.json",
              "*/sessionInfo.txt",
              "*/*/sessionInfo.txt"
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
          "doc": "The plot tasks normally leave capture.stdout empty. Help, version and missing required options print to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors and graphics messages appear on stderr. For example fan layout reports a replaced y scale even on success. Missing tree or outdir prints usage and exits 2. Invalid map columns and duplicate keys can fail after a new directory has been created. A data column x used for colour caused a rendering error, leaving an SVG scaffold without summaries. Check the exit status before interpreting any file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The four file ports collect the known helper filenames under one or two non-hidden, job-relative directory levels. A deeper, hidden or external native directory requires separate retrieval. Forced reuse can leave stale graphics. stderr is in the runner log."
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
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_tree.R"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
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
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "formats"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "label_column"
              },
              {
                "input": "color_by"
              },
              {
                "input": "title"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "dpi"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "point_size"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "force"
              },
              {
                "input": "style"
              },
              {
                "input": "align"
              },
              {
                "input": "transform"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "label_colour"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "metadata-id-needs-file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "metadata"
              }
            },
            "doc": "Choose a matching table for its column selector. One selector alone can be misread as a file path in the fixed release.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_tree.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_common.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "metadata_id"
              }
            }
          },
          {
            "key": "map-from-needs-file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "label_map"
              }
            },
            "doc": "Choose a matching table for its column selector. One selector alone can be misread as a file path in the fixed release.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_tree.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_common.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "map_from"
              }
            }
          },
          {
            "key": "map-to-needs-file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "label_map"
              }
            },
            "doc": "Choose a matching table for its column selector. One selector alone can be misread as a file path in the fixed release.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_tree.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_common.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "map_to"
              }
            }
          },
          {
            "key": "nonempty-formats",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "formats"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "formats"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Give a nonempty formats value; select a named format when a graphic is wanted.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_tree.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_common.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "formats"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the command options",
            "doc": "Display help from the selected installed command. Read the plotting options in capture.stdout.",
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
                "doc": "Display help from the selected installed command. Read the plotting options in capture.stdout.",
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
                        "op": "defined",
                        "ref": {
                          "input": "tree"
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
                          "input": "metadata"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "label_map"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "layout"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "formats"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "metadata_id"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_from"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_to"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "label_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "color_by"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "title"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "width"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "height"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dpi"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "tip_size"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "point_size"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hide_labels"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "force"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "style"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "align"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "transform"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "offset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "padding"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "scale"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "scale_width"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "scale_label"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "branch_width"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "branch_colour"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "label_colour"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-help",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read the installed tool version",
            "doc": "Display the version of the selected command. Read bioviz-tree 0.2.0 (Bioconductor 3.23) in capture.stdout.",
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
                "doc": "Display the version of the selected command. Read bioviz-tree 0.2.0 (Bioconductor 3.23) in capture.stdout.",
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
                        "op": "defined",
                        "ref": {
                          "input": "tree"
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
                          "input": "metadata"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "label_map"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "layout"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "formats"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "metadata_id"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_from"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_to"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "label_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "color_by"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "title"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "width"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "height"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dpi"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "tip_size"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "point_size"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hide_labels"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "force"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "style"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "align"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "transform"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "offset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "padding"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "scale"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "scale_width"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "scale_label"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "branch_width"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "branch_colour"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "label_colour"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-version/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-version",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-version/stdout.txt"
            ]
          },
          {
            "key": "default",
            "label": "Plot an unannotated Newick tree",
            "doc": "Give one named Newick tree and a new or empty output directory. The default rectangular journal plot uses the original tree tip labels, automatic dimensions and a scale bar when branch lengths are present. The expected default graphics are tree.pdf, tree.png and tree.svg. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "dpi"
              },
              {
                "input": "height"
              },
              {
                "input": "point_size"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give one named Newick tree and a new or empty output directory. The default rectangular journal plot uses the original tree tip labels, automatic dimensions and a scale bar when branch lengths are present. The expected default graphics are tree.pdf, tree.png and tree.svg. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-default",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                          "input": "label_map"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "layout"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "formats"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "metadata_id"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_from"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_to"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "label_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "color_by"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hide_labels"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "force"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "style"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "align"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "transform"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "offset"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "padding"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "scale"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "scale_width"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "scale_label"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "branch_width"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "branch_colour"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "label_colour"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-default/outputs/plots/versions.tsv"
            ]
          },
          {
            "key": "svg",
            "label": "Return a vector plot and run records",
            "doc": "Choose svg for the single requested graphic. Read tree.svg from the result directory together with the annotation and run summaries. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "layout"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose svg for the single requested graphic. Read tree.svg from the result directory together with the annotation and run summaries. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-svg",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                            "input": "formats"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "formats"
                          },
                          "value": "svg"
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
                          "input": "label_map"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "metadata_id"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_from"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_to"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-svg/outputs/plots/versions.tsv"
            ]
          },
          {
            "key": "map",
            "label": "Relabel tree tips with a mapping table",
            "doc": "Supply the Newick file and a label map keyed on original tip IDs. Here tipA and tipC gain new display labels; tipB is kept. The map also contains an unused row. Examine tree_tip_annotations.tsv for the tip-by-tip changes. The rectangular helper uses extra padding for display labels; check the actual SVG against the map text. Numeric-looking map keys and display values can also lose leading zeros when the table is parsed. The label_map_rows metric counts input rows, including the unused row. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "label_map"
              },
              {
                "input": "formats"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "label_map"
              },
              {
                "input": "formats"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the Newick file and a label map keyed on original tip IDs. Here tipA and tipC gain new display labels; tipB is kept. The map also contains an unused row. Examine tree_tip_annotations.tsv for the tip-by-tip changes. The rectangular helper uses extra padding for display labels; check the actual SVG against the map text. Numeric-looking map keys and display values can also lose leading zeros when the table is parsed. The label_map_rows metric counts input rows, including the unused row. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "label_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-map",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "label_map"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/map.csv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/cross-x/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/release.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/map.csv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-map/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/cross-x/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/release.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "metadata",
            "label": "Colour tips by a metadata column",
            "doc": "Supply a metadata table and select group as the colour column. Original IDs link the tree and table; an unmatched tip remains in the tree. Read the actual labels and joined group in tree_tip_annotations.tsv. Rename a non-ID data column called node before plotting. This fixed renderer can put annotations at different tips even if all metadata IDs matched. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "color_by"
              },
              {
                "input": "formats"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "color_by"
              },
              {
                "input": "formats"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a metadata table and select group as the colour column. Original IDs link the tree and table; an unmatched tip remains in the tree. Read the actual labels and joined group in tree_tip_annotations.tsv. Rename a non-ID data column called node before plotting. This fixed renderer can put annotations at different tips even if all metadata IDs matched. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "metadata.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "color_by"
                    },
                    "value": "group"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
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
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "metadata"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "color_by"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "color_by"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/metadata.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/cross-x/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/release.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/metadata.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-metadata/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/cross-x/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/release.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "annotated",
            "label": "Combine a label map, metadata and specified graphic sizes",
            "doc": "Supply the tree, map and metadata. The chosen metadata_label column replaces nonempty mapped display labels after matching; tipC retains its map label. The example adds a title and requests 4 by 3 inches at 72 dpi, giving a 288 by 216 pixel PNG and two vector graphics. All three labels lie within the SVG page, but the opaque legend covers the last 19.19 points of Beta from table. Rendering the same example at 8 by 3 inches leaves a 16.27 point gap. Check the legend and labels on the final figure. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "label_map"
              },
              {
                "input": "metadata"
              },
              {
                "input": "label_column"
              },
              {
                "input": "color_by"
              },
              {
                "input": "title"
              },
              {
                "input": "formats"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "dpi"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "force"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "transform"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "label_map"
              },
              {
                "input": "metadata"
              },
              {
                "input": "label_column"
              },
              {
                "input": "color_by"
              },
              {
                "input": "title"
              },
              {
                "input": "formats"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "dpi"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the tree, map and metadata. The chosen metadata_label column replaces nonempty mapped display labels after matching; tipC retains its map label. The example adds a title and requests 4 by 3 inches at 72 dpi, giving a 288 by 216 pixel PNG and two vector graphics. All three labels lie within the SVG page, but the opaque legend covers the last 19.19 points of Beta from table. Rendering the same example at 8 by 3 inches leaves a 16.27 point gap. Check the legend and labels on the final figure. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "label_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "metadata.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "label_column"
                    },
                    "value": "metadata_label"
                  },
                  {
                    "ref": {
                      "input": "color_by"
                    },
                    "value": "group"
                  },
                  {
                    "ref": {
                      "input": "title"
                    },
                    "value": "Three example tips"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "pdf,png,svg"
                  },
                  {
                    "ref": {
                      "input": "width"
                    },
                    "value": 4.0
                  },
                  {
                    "ref": {
                      "input": "height"
                    },
                    "value": 3.0
                  },
                  {
                    "ref": {
                      "input": "dpi"
                    },
                    "value": 72
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-annotated",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "metadata"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "label_map"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "label_column"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "label_column"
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
                            "input": "color_by"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "color_by"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "width"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "height"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dpi"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/map.csv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/metadata.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/legend-02/result.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/cross-x/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/release.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/map.csv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/metadata.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/legend-02/result.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/cross-x/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/release.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "explicit-columns",
            "label": "Join explicitly named columns in two input tables",
            "doc": "Use key to match metadata and source_key/destination for the map. The nick field overrides mapped text only on matching nonempty metadata values. Colour uses cohort. Inspect the final per-tip table alongside the original tree and both source tables. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "label_map"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "label_column"
              },
              {
                "input": "color_by"
              },
              {
                "input": "formats"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "layout"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "label_map"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "label_column"
              },
              {
                "input": "color_by"
              },
              {
                "input": "formats"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use key to match metadata and source_key/destination for the map. The nick field overrides mapped text only on matching nonempty metadata values. Colour uses cohort. Inspect the final per-tip table alongside the original tree and both source tables. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "metadata_id"
                    },
                    "value": "key"
                  },
                  {
                    "ref": {
                      "input": "label_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom-map.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "map_from"
                    },
                    "value": "source_key"
                  },
                  {
                    "ref": {
                      "input": "map_to"
                    },
                    "value": "destination"
                  },
                  {
                    "ref": {
                      "input": "label_column"
                    },
                    "value": "nick"
                  },
                  {
                    "ref": {
                      "input": "color_by"
                    },
                    "value": "cohort"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-explicit-columns",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "metadata"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "label_map"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "metadata_id"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "metadata_id"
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
                            "input": "map_from"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "map_from"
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
                            "input": "map_to"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "map_to"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/custom.csv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/custom-map.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/custom.csv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/custom-map.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-explicit-columns/outputs/plots/versions.tsv"
            ]
          },
          {
            "key": "fallback-columns",
            "label": "Use positional fallback for unconventional table headings",
            "doc": "The metadata table has no preferred ID name and uses its first column. The map uses its first and second columns when its headings match no preferred name. The summary records the chosen headings. Read tree_plot_summary.tsv for metadata_id_column, label_map_from and label_map_to. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "label_map"
              },
              {
                "input": "formats"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "layout"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "label_map"
              },
              {
                "input": "formats"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The metadata table has no preferred ID name and uses its first column. The map uses its first and second columns when its headings match no preferred name. The summary records the chosen headings. Read tree_plot_summary.tsv for metadata_id_column, label_map_from and label_map_to. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "fallback.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "label_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "plain-map.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fallback-columns",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "metadata"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "label_map"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "metadata_id"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_from"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_to"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/fallback.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/plain-map.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/fallback.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/plain-map.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fallback-columns/outputs/plots/versions.tsv"
            ]
          },
          {
            "key": "circular",
            "label": "Draw a circular PNG without tip labels",
            "doc": "Select circular, request PNG and hide the labels. The tip point size is 3. At 4 by 3 inches and 72 dpi this produces a 288 by 216 pixel graphic. Radial layout does not draw the branch scale bar. Use the accompanying annotations to recover original and display labels. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "layout"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "point_size"
              },
              {
                "input": "formats"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "dpi"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "force"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "layout"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "point_size"
              },
              {
                "input": "formats"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "dpi"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select circular, request PNG and hide the labels. The tip point size is 3. At 4 by 3 inches and 72 dpi this produces a 288 by 216 pixel graphic. Radial layout does not draw the branch scale bar. Use the accompanying annotations to recover original and display labels. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "layout"
                    },
                    "value": "circular"
                  },
                  {
                    "ref": {
                      "input": "hide_labels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "point_size"
                    },
                    "value": 3.0
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "png"
                  },
                  {
                    "ref": {
                      "input": "width"
                    },
                    "value": 4.0
                  },
                  {
                    "ref": {
                      "input": "height"
                    },
                    "value": 3.0
                  },
                  {
                    "ref": {
                      "input": "dpi"
                    },
                    "value": 72
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-circular",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                            "input": "layout"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "layout"
                          },
                          "value": "circular"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "formats"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "formats"
                          },
                          "value": "png"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "hide_labels"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "hide_labels"
                          },
                          "value": true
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-circular/outputs/plots/versions.tsv"
            ]
          },
          {
            "key": "fan",
            "label": "Draw a fan-layout vector tree",
            "doc": "Choose fan layout and SVG and set tip-label size to 2. The annotations and runtime provenance accompany the figure. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "layout"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "formats"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "layout"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "formats"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose fan layout and SVG and set tip-label size to 2. The annotations and runtime provenance accompany the figure. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "layout"
                    },
                    "value": "fan"
                  },
                  {
                    "ref": {
                      "input": "tip_size"
                    },
                    "value": 2.0
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fan",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                            "input": "layout"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "layout"
                          },
                          "value": "fan"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-fan/outputs/plots/versions.tsv"
            ]
          },
          {
            "key": "subset",
            "label": "Request a subset of formats",
            "doc": "Give a comma-separated list of formats. The example requests png,svg,png and produces one PNG and one SVG. The summary records the distinct formats in initial order. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "dpi"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "force"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "dpi"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a comma-separated list of formats. The example requests png,svg,png and produces one PNG and one SVG. The summary records the distinct formats in initial order. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "png,svg,png"
                  },
                  {
                    "ref": {
                      "input": "width"
                    },
                    "value": 4.0
                  },
                  {
                    "ref": {
                      "input": "height"
                    },
                    "value": 3.0
                  },
                  {
                    "ref": {
                      "input": "dpi"
                    },
                    "value": 72
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-subset",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                            "input": "formats"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "formats"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-subset/outputs/plots/versions.tsv"
            ]
          },
          {
            "key": "hidden-label-data",
            "label": "Keep annotation labels while hiding their graphic text",
            "doc": "Supply metadata and a label column and request hidden tip labels. Examine tree_tip_annotations.tsv for the display names even though those names are hidden in the graphic. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_column"
              },
              {
                "input": "formats"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_column"
              },
              {
                "input": "formats"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply metadata and a label column and request hidden tip labels. Examine tree_tip_annotations.tsv for the display names even though those names are hidden in the graphic. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "metadata.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "hide_labels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "label_column"
                    },
                    "value": "metadata_label"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hidden-label-data",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "metadata"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "label_column"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "label_column"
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
                            "input": "hide_labels"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "hide_labels"
                          },
                          "value": true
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/metadata.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/metadata.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-label-data/outputs/plots/versions.tsv"
            ]
          },
          {
            "key": "force",
            "label": "Refresh outputs in a dedicated run directory",
            "doc": "Opt in to a populated output directory only when replacing its known helper outputs is intended. The example requests SVG. A preexisting unrelated file and an old tree.png are retained by native --force. Inspect this run's output_files field and manifest to identify current plots. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "force"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "force"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Opt in to a populated output directory only when replacing its known helper outputs is intended. The example requests SVG. A preexisting unrelated file and an old tree.png are retained by native --force. Inspect this run's output_files field and manifest to identify current plots. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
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
                "key": "select-force",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-guard/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-guard/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-guard/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-guard/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-guard/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-guard/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-guard/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-hidden-guard/stderr.txt"
            ]
          },
          {
            "key": "annotation-columns",
            "label": "Use a metadata column that collides with a built-in name",
            "doc": "The example metadata has display_label and label columns. The helper retains the built-in columns and appends prefixed names. Select metadata_display_label for new display text. Check tree_tip_annotations.tsv for the resolved names. Prefixing uses a single pass. A table which already has metadata_label alongside label can overwrite data or generate metadata_metadata_label depending on the input column order. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "label_column"
              },
              {
                "input": "formats"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "label_column"
              },
              {
                "input": "formats"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The example metadata has display_label and label columns. The helper retains the built-in columns and appends prefixed names. Select metadata_display_label for new display text. Check tree_tip_annotations.tsv for the resolved names. Prefixing uses a single pass. A table which already has metadata_label alongside label can overwrite data or generate metadata_metadata_label depending on the input column order. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "conflict.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "label_column"
                    },
                    "value": "metadata_display_label"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-annotation-columns",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "metadata"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "label_column"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "label_column"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/conflict.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/cross-x/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/release.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/conflict.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotation-columns/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/cross-x/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/release.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "existing-column",
            "label": "Colour by original tip labels",
            "doc": "Use the built-in label column with no metadata file. The colour categories are the original tip names. Read the annotation table to check them. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "color_by"
              },
              {
                "input": "formats"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "layout"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "color_by"
              },
              {
                "input": "formats"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the built-in label column with no metadata file. The colour categories are the original tip names. Read the annotation table to check them. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "color_by"
                    },
                    "value": "label"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-existing-column",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                            "input": "color_by"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "color_by"
                          },
                          "value": "label"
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
                          "input": "label_map"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "metadata_id"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_from"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "map_to"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "label_column"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-existing-column/outputs/plots/versions.tsv"
            ]
          },
          {
            "key": "leading-zeros-strings",
            "label": "Check metadata for zero-padded identifiers",
            "doc": "The supplied tree uses 001, 002 and 003. The example metadata column also has the text ID X03, so fread reads it as text and matches the first two tips. With the all-numeric numeric_ids.tsv the same identifiers lost their leading zeros and matched none. Compare metadata_matched_tips and the actual tip rows; both runs generated an SVG. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "formats"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "formats"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The supplied tree uses 001, 002 and 003. The example metadata column also has the text ID X03, so fread reads it as text and matches the first two tips. With the all-numeric numeric_ids.tsv the same identifiers lost their leading zeros and matched none. Compare metadata_matched_tips and the actual tip rows; both runs generated an SVG. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "numbered.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "text_ids.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-leading-zeros-strings",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "metadata"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/numbered.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/text_ids.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/numbered.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/numeric_ids.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/cross-x/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/release.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/numbered.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/text_ids.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-strings/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/numbered.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/numeric_ids.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-leading-zeros-numeric/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/cross-x/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/release.json"
            ]
          },
          {
            "key": "nested-dir",
            "label": "Collect results from a nested directory",
            "doc": "Use nested/figures as a new output path with SVG selected. The helper creates both directories. The CWL ports return the SVG and five records from this two-level path. Deeper destinations need separate retrieval. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use nested/figures as a new output path with SVG selected. The helper creates both directories. The CWL ports return the SVG and five records from this two-level path. Deeper destinations need separate retrieval. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "nested/figures"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-nested-dir",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/outputs/nested/figures/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/outputs/nested/figures/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/outputs/nested/figures/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/outputs/nested/figures/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/outputs/nested/figures/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/outputs/nested/figures/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/outputs/nested/figures/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/outputs/nested/figures/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/outputs/nested/figures/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-nested-dir/outputs/nested/figures/versions.tsv"
            ]
          },
          {
            "key": "journal",
            "label": "Inspect a journal-style tree",
            "doc": "Choose journal and request SVG. The rectangular synthetic tree has branch lengths. Inspect its branch thickness and scale caption in the SVG alongside the effective settings in run.manifest.json. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "style"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "style"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose journal and request SVG. The rectangular synthetic tree has branch lengths. Inspect its branch thickness and scale caption in the SVG alongside the effective settings in run.manifest.json. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "style"
                    },
                    "value": "journal"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-journal",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                            "input": "style"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "style"
                          },
                          "value": "journal"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-journal/outputs/plots/versions.tsv"
            ]
          },
          {
            "key": "classic",
            "label": "Align tip labels using a classic style",
            "doc": "Select classic and guide for the rectangular layout. The result uses the classic branch width and visible tip points with dotted guides for separated tip endpoints. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "style"
              },
              {
                "input": "align"
              },
              {
                "input": "title"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "style"
              },
              {
                "input": "align"
              },
              {
                "input": "title"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select classic and guide for the rectangular layout. The result uses the classic branch width and visible tip points with dotted guides for separated tip endpoints. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "style"
                    },
                    "value": "classic"
                  },
                  {
                    "ref": {
                      "input": "align"
                    },
                    "value": "guide"
                  },
                  {
                    "ref": {
                      "input": "title"
                    },
                    "value": "Classic plot"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-classic",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                            "input": "style"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "style"
                          },
                          "value": "classic"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "align"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "align"
                          },
                          "value": "guide"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-classic/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json"
            ]
          },
          {
            "key": "minimal",
            "label": "Draw a minimal tree without a scale",
            "doc": "Select minimal and disable the scale bar. The summary records minimal and none; check the vector graphic and effective bar fields. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "style"
              },
              {
                "input": "scale"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "style"
              },
              {
                "input": "scale"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select minimal and disable the scale bar. The summary records minimal and none; check the vector graphic and effective bar fields. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "style"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "scale"
                    },
                    "value": "none"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-minimal",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                            "input": "style"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "style"
                          },
                          "value": "minimal"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "scale"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scale"
                          },
                          "value": "none"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-minimal/outputs/plots/versions.tsv"
            ]
          },
          {
            "key": "pretty",
            "label": "Make mapped display names easier to read",
            "doc": "The supplied mapping table uses underscores and a pipe in North__ridge|West. The pretty transformation produces North ridge / West in the annotation table and graphic; the original tree tip remains tipA. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "label_map"
              },
              {
                "input": "transform"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "label_map"
              },
              {
                "input": "transform"
              },
              {
                "input": "align"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The supplied mapping table uses underscores and a pipe in North__ridge|West. The pretty transformation produces North ridge / West in the annotation table and graphic; the original tree tip remains tipA. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "label_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "display.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "transform"
                    },
                    "value": "pretty"
                  },
                  {
                    "ref": {
                      "input": "align"
                    },
                    "value": "none"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pretty",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "label_map"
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
                          "value": "pretty"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/display.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/display.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-pretty/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json"
            ]
          },
          {
            "key": "custom-styling",
            "label": "Set branch and tip appearance",
            "doc": "The example overrides line width, branch colour, text colour, point and label sizes, label offset and right padding. Look for the requested colours in the SVG and compare its dimensions and sizes to the recorded parameters. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "point_size"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "title"
              },
              {
                "input": "style"
              },
              {
                "input": "align"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "point_size"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "title"
              },
              {
                "input": "style"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The example overrides line width, branch colour, text colour, point and label sizes, label offset and right padding. Look for the requested colours in the SVG and compare its dimensions and sizes to the recorded parameters. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "branch_width"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "branch_colour"
                    },
                    "value": "#225588"
                  },
                  {
                    "ref": {
                      "input": "label_colour"
                    },
                    "value": "#772233"
                  },
                  {
                    "ref": {
                      "input": "point_size"
                    },
                    "value": 2.5
                  },
                  {
                    "ref": {
                      "input": "tip_size"
                    },
                    "value": 2.1
                  },
                  {
                    "ref": {
                      "input": "offset"
                    },
                    "value": 0.08
                  },
                  {
                    "ref": {
                      "input": "padding"
                    },
                    "value": 0.9
                  },
                  {
                    "ref": {
                      "input": "title"
                    },
                    "value": "Custom plot"
                  },
                  {
                    "ref": {
                      "input": "style"
                    },
                    "value": "classic"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-custom-styling",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "branch_width"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "branch_colour"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "branch_colour"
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
                            "input": "label_colour"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "label_colour"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "offset"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "padding"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-styling/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json"
            ]
          },
          {
            "key": "custom-bar",
            "label": "Label an explicit branch-length scale",
            "doc": "Give a rectangular tree with branch lengths, a positive width and a caption. At width 1.25 the supplied tree receives a bar captioned 1.25 units. Check effective width and caption in both plot and summary. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "scale_label"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a rectangular tree with branch lengths, a positive width and a caption. At width 1.25 the supplied tree receives a bar captioned 1.25 units. Check effective width and caption in both plot and summary. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "scale"
                    },
                    "value": "auto"
                  },
                  {
                    "ref": {
                      "input": "scale_width"
                    },
                    "value": 1.25
                  },
                  {
                    "ref": {
                      "input": "scale_label"
                    },
                    "value": "1.25 units"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-custom-bar",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                            "input": "scale"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scale"
                          },
                          "value": "auto"
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "scale_width"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "scale_label"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "scale_label"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-branches-01/review-edge-coordinates/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-custom-bar/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-branches-01/review-edge-coordinates/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-style-audit-02/svg-geometry.json"
            ]
          },
          {
            "key": "bar-on-branchless",
            "label": "Plot a tree without branch lengths",
            "doc": "Select this file-based use when branch lengths are absent. The artificial input contains only a topology. Even a requested auto mode and explicit width do not draw a scale. The effective width and label in the summary are NA. A separate tree with just one edge length absent used topology-based horizontal positions yet still showed a scale of 0.5 with empty stderr. Inspect every edge when interpreting branch lengths. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "scale_label"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select this file-based use when branch lengths are absent. The artificial input contains only a topology. Even a requested auto mode and explicit width do not draw a scale. The effective width and label in the summary are NA. A separate tree with just one edge length absent used topology-based horizontal positions yet still showed a scale of 0.5 with empty stderr. Inspect every edge when interpreting branch lengths. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "unscaled.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "scale"
                    },
                    "value": "auto"
                  },
                  {
                    "ref": {
                      "input": "scale_width"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "scale_label"
                    },
                    "value": "Unused"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bar-on-branchless",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/unscaled.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/flat.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-branches-01/review-edge-coordinates/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/unscaled.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-branchless/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/flat.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-zero-width/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-branches-01/review-edge-coordinates/stdout.txt"
            ]
          },
          {
            "key": "numeric-colours",
            "label": "Colour tips by a numeric measurement",
            "doc": "Join score.tsv by the original tip IDs and select score. Numeric values use a continuous viridis scale. Compare the three values in the annotations and the colour scale in the plot. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "metadata"
              },
              {
                "input": "color_by"
              },
              {
                "input": "style"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "metadata"
              },
              {
                "input": "color_by"
              },
              {
                "input": "style"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Join score.tsv by the original tip IDs and select score. Numeric values use a continuous viridis scale. Compare the three values in the annotations and the colour scale in the plot. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "score.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "color_by"
                    },
                    "value": "score"
                  },
                  {
                    "ref": {
                      "input": "style"
                    },
                    "value": "journal"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-numeric-colours",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "metadata"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "color_by"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "color_by"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/score.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/score.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json"
            ]
          },
          {
            "key": "bar-on-flat",
            "label": "Inspect a scale produced on zero-length branches",
            "doc": "The file flat.nwk gives every branch length as zero. Unlike a tree that omits branch lengths, its computed horizontal range falls back to 1 for scale selection and the helper draws a bar labelled 0.2. Inspect the source Newick before treating this caption as evidence of a nonzero observed distance. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "scale"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "scale"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The file flat.nwk gives every branch length as zero. Unlike a tree that omits branch lengths, its computed horizontal range falls back to 1 for scale selection and the helper draws a bar labelled 0.2. Inspect the source Newick before treating this caption as evidence of a nonzero observed distance. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "flat.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "scale"
                    },
                    "value": "auto"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bar-on-flat",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                            "input": "scale"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scale"
                          },
                          "value": "auto"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/flat.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-branches-01/review-edge-coordinates/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/flat.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-bar-on-flat/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-branches-01/review-edge-coordinates/stdout.txt"
            ]
          },
          {
            "key": "many-categories",
            "label": "Check colour coverage for many discrete groups",
            "doc": "The example has ten matched groups. The fixed Dark2 palette supplies at most eight discrete colours: the native tool warns and drops two tip points while still writing the figure and ten correctly joined annotation rows. Read stderr, the actual plotted points and the source metadata before interpreting groups. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "metadata"
              },
              {
                "input": "color_by"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "height"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              },
              {
                "input": "width"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "metadata"
              },
              {
                "input": "color_by"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The example has ten matched groups. The fixed Dark2 palette supplies at most eight discrete colours: the native tool warns and drops two tip points while still writing the figure and ten correctly joined annotation rows. Read stderr, the actual plotted points and the source metadata before interpreting groups. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "groups.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "more-groups.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "color_by"
                    },
                    "value": "group"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-many-categories",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "metadata"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "color_by"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "color_by"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/groups.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/more-groups.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/score.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/groups.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/more-groups.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-many-categories/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/score.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-numeric-colours/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json"
            ]
          },
          {
            "key": "specific-width",
            "label": "Set figure width and derive the height",
            "doc": "Specify a width in inches and leave height unset. The rectangular example uses a width of 10 inches. Read the chosen plot_height in the metric/value summary. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "width"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "width"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Specify a width in inches and leave height unset. The rectangular example uses a width of 10 inches. Read the chosen plot_height in the metric/value summary. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "width"
                    },
                    "value": 10.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-specific-width",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "width"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "height"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/outputs/plots/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-width/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/independent/native-own-01/observations.json"
            ]
          },
          {
            "key": "specific-height",
            "label": "Set figure height and derive the width",
            "doc": "Specify height alone and let r2 choose width based on layout and label length. The example requests 5.5 inches high. Read the effective plot_width and plot_height. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "height"
              },
              {
                "input": "align"
              },
              {
                "input": "branch_colour"
              },
              {
                "input": "branch_width"
              },
              {
                "input": "color_by"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "hide_labels"
              },
              {
                "input": "label_colour"
              },
              {
                "input": "label_column"
              },
              {
                "input": "label_map"
              },
              {
                "input": "layout"
              },
              {
                "input": "map_from"
              },
              {
                "input": "map_to"
              },
              {
                "input": "metadata"
              },
              {
                "input": "metadata_id"
              },
              {
                "input": "offset"
              },
              {
                "input": "padding"
              },
              {
                "input": "point_size"
              },
              {
                "input": "scale"
              },
              {
                "input": "scale_label"
              },
              {
                "input": "scale_width"
              },
              {
                "input": "style"
              },
              {
                "input": "tip_size"
              },
              {
                "input": "title"
              },
              {
                "input": "transform"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "outdir"
              },
              {
                "input": "formats"
              },
              {
                "input": "height"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Specify height alone and let r2 choose width based on layout and label length. The example requests 5.5 inches high. Read the effective plot_width and plot_height. Use a fresh relative run directory for CWL collection. Read the plot files and the five named records from the declared file ports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "plots"
                  },
                  {
                    "ref": {
                      "input": "formats"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "height"
                    },
                    "value": 5.5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-specific-height",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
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
                      "op": "defined",
                      "ref": {
                        "input": "height"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "width"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/outputs/plots/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/outputs/plots/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/outputs/plots/tree_plot_summary.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/outputs/plots/tree_tip_annotations.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/outputs/plots/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plot-files",
              "annotations",
              "summary-table",
              "run-records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-specific-height/outputs/plots/versions.tsv"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The plot tasks normally leave capture.stdout empty. Help, version and missing required options print to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_tree.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and graphics messages appear on stderr. For example fan layout reports a replaced y scale even on success. Missing tree or outdir prints usage and exits 2. Invalid map columns and duplicate keys can fail after a new directory has been created. A data column x used for colour caused a rendering error, leaving an SVG scaffold without summaries. Check the exit status before interpreting any file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/installed/R/bioviz_tree.R",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-help/stdout.txt"
            ]
          },
          {
            "key": "query-help",
            "label": "Read the command options",
            "doc": "Read the plotting options in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-help/stdout.txt"
            ]
          },
          {
            "key": "query-version",
            "label": "Read the installed tool version",
            "doc": "Read bioviz-tree 0.2.0 (Bioconductor 3.23) in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-version/stdout.txt"
            ]
          },
          {
            "key": "plot-files",
            "label": "Plot graphics",
            "doc": "PDF and SVG use the requested physical dimensions. PNG uses width and height in inches times dpi. The helper writes one graphic per distinct requested format and the default is all three. Rectangular r2 figures use extra right margin and turn panel clipping off. The legend can cover labels inside the page. It overlaps the end of Beta from table in the 4 by 3 inch example. The same example at 8 by 3 inches leaves the label clear. On a forced rerun an old unrequested tree.png can match the collection. Check output_files in the summary.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/map.csv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/metadata.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/versions.tsv"
            ],
            "output": "plot_files"
          },
          {
            "key": "annotations",
            "label": "Original IDs and joined labels",
            "doc": "Each tip has an original label and a display_label followed by available joined columns. NA marks a missing value. Match statistics count tip positions, so a repeated tip ID can count twice. Use this table to check each join. A non-ID metadata column named node can make ggtree attach rows to different plotted tips even when counts and this table are correct. Renaming it to node_info restored the expected labels in the control. Check individual labelled tip positions in the graphic.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/map.csv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/metadata.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/versions.tsv"
            ],
            "output": "annotations"
          },
          {
            "key": "summary-table",
            "label": "Run counts and current plot names",
            "doc": "The metric/value table includes tip_count, internal_node_count, input row counts, matched tip positions, a comma-separated list of unmatched tips, layout, style, label_align, label_transform, scale_bar, effective bar width and text, title, physical plot dimensions, formats and output_files. The unmatched field contains tip names. With no metadata input it lists all tips. Matched tips may have missing colour values. Check the actual SVG, stderr and source edge lengths when interpreting colours or a scale bar.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/map.csv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/metadata.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/versions.tsv"
            ],
            "output": "summary_table"
          },
          {
            "key": "run-records",
            "label": "Versions, run arguments and R session",
            "doc": "versions.tsv lists components and versions. run.manifest.json records command_args, input paths, plot names, parameters, UTC time, runtime and counts. The parameters record effective plot size, point and tip-label sizes, offset, padding and scale settings. Explicit colour arguments remain visible in command_args. A single name in a JSON list may be written as a scalar. When labels are hidden, effective offset and padding are the text NA. When no scale bar is drawn its manifest values are empty objects; the corresponding summary TSV cells read NA. sessionInfo.txt describes the R session.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/map.csv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/metadata.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-annotated/outputs/plots/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/fixtures/inputs/tiny.nwk",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_plot_summary.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/tree_tip_annotations.tsv",
              "../../../../../../logs/bio/tools/bioconductor-bioviz/3.23-r2/rev-1/native-01/tree-force/outputs/plots/versions.tsv"
            ],
            "output": "run_records"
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
