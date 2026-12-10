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
  "taffish:entryBasis": "The fixed tag declares six commands: R, Rscript, rnaseq-runtime-info, rnaseq-deseq2, rnaseq-tximport and rnaseq-pca. The graph also describes the package launcher and the documented R CMD dispatcher. Its 18 delegated help paths were checked against the fixed Linux ARM64 release.",
  "taffish:app": {
    "repository": "https://github.com/taffish/bioconductor-rnaseq",
    "name": "bioconductor-rnaseq",
    "version": "3.23-r1",
    "command": "taf-bioconductor-rnaseq"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "TAFFISH RNA-seq package launcher",
      "doc": "Use #tximport to convert local transcript quantifications, #deseq2 to fit a model to raw gene counts, #pca to ordinate an existing expression matrix, or #runtime-info for package versions. Choose #rscript for a trusted R program and #r or #r-cmd for R and its command suite. Without arguments this launcher selects Rscript. The wrapper sends a leading bare script path to command mode even after --. Use taf-bioconductor-rnaseq Rscript analysis.R. Option-leading invocations after -- use Rscript, for example -- --version.",
      "baseCommand": [
        "taf-bioconductor-rnaseq"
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
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Tagged launcher queries and compile-only routing."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/result.json"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/wrapper-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-help",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/wrapper-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read the packaging version",
            "doc": "Show the package identity. Read bioconductor-rnaseq 3.23-r1 in capture.stdout.",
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
                "doc": "Show the package identity. Read bioconductor-rnaseq 3.23-r1 in capture.stdout.",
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/wrapper-version/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-version",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/wrapper-version/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/compile-default/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-compile",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/compile-default/stdout.txt"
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
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed-commands.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for launcher and compile diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed-commands.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Read the package help",
            "doc": "Read the package's command list and usage in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/wrapper-help/stdout.txt"
            ]
          },
          {
            "key": "query-version",
            "label": "Read the packaging version",
            "doc": "Read bioconductor-rnaseq 3.23-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/wrapper-version/stdout.txt"
            ]
          },
          {
            "key": "query-compile",
            "label": "Inspect the generated runner",
            "doc": "The generated shell command is in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/compile-default/stdout.txt"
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
        "taf-bioconductor-rnaseq",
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
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-help",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-help/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-version/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-version",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-version/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-home/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-home/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/sum.R",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-default-file/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/sum.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-default-file/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-script-args/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom.R"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-script-args/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom.R"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-expression/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-expression/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-stdin/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/sum.R"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-stdin/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/sum.R"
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
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed-commands.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Interpreter and script diagnostics go to stderr. An error can leave files already written by that program.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed-commands.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-help/stdout.txt"
            ]
          },
          {
            "key": "query-help",
            "label": "Read the command options",
            "doc": "Read the installed R syntax and switches in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-help/stdout.txt"
            ]
          },
          {
            "key": "query-version",
            "label": "Read the installed tool version",
            "doc": "Read R version 4.6.0 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-version/stdout.txt"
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
        "taf-bioconductor-rnaseq",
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
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-bare/stdout.txt"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-bare/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-bare/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-BATCH/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-BATCH/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-COMPILE/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-COMPILE/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-SHLIB/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-SHLIB/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-INSTALL/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-INSTALL/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-REMOVE/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-REMOVE/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-build/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-build/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-check/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-check/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-LINK/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-LINK/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Rprof/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Rprof/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Rdconv/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Rdconv/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Rd2pdf/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Rd2pdf/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Rd2txt/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Rd2txt/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Stangle/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Stangle/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Sweave/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Sweave/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Rdiff/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-Rdiff/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-config/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-config/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-javareconf/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-javareconf/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-rtags/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-help-rtags/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-config-value/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-config-value/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-batch-program/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/sum.R",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-batch-program/outputs/result.Rout"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "transcript"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-batch-program/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/sum.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-batch-program/outputs/result.Rout"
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
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-bare/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and exit status for a missing or misspelled command.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-bare/stdout.txt"
            ]
          },
          {
            "key": "transcript",
            "label": "BATCH transcript",
            "doc": "An explicit result.Rout receives the program text, the printed 5 and session/timing text. Read it in batch_transcripts. Files outside the working directory or with other suffixes need separate retrieval.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-batch-program/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/sum.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/R-cmd-batch-program/outputs/result.Rout"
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
        "taf-bioconductor-rnaseq",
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
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json"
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
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-script-output/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/write.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/points.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-script-output/outputs/report.tsv"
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
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-script-output/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/write.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/points.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-script-output/outputs/report.tsv"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-help",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-help/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-version/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-version",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-version/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/sum.R",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-default-file/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/sum.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-default-file/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-args/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom.R",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-default-args/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-args/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-default-args/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-expression/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-default-expression/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-expression/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-default-expression/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-stdin/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/sum.R",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-default-stdin/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-stdin/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/sum.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-default-stdin/stdout.txt"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-stdin-args/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom.R"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-stdin-args/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom.R"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-script-output/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/write.R",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/points.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-script-output/outputs/report.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-script-output/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/write.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/points.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-script-output/outputs/report.tsv"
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
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-ordered-assign/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-ordered-assign/stdout.txt"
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
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed-commands.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Interpreter and script diagnostics go to stderr. An error can leave files already written by that program.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed-commands.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-help/stdout.txt"
            ]
          },
          {
            "key": "query-help",
            "label": "Read the command options",
            "doc": "Read the installed Rscript syntax and switches in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-help/stdout.txt"
            ]
          },
          {
            "key": "query-version",
            "label": "Read the installed tool version",
            "doc": "Read R version 4.6.0 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-version/stdout.txt"
            ]
          },
          {
            "key": "report-file",
            "label": "Table written by the example",
            "doc": "write.R reads points.tsv and writes report.tsv with id and doubled columns. This example replaces the named output if it exists. The text_reports port collects report.tsv. Arbitrary R programs can produce other files.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-script-output/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/write.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/points.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/Rscript-script-output/outputs/report.tsv"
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
      "label": "List packaged R and RNA-seq library versions",
      "doc": "Invoke rnaseq-runtime-info by itself to read the component/version table. It computes the versions of this R runtime and the named packages at invocation time. The checked result matches the installed runtime-versions.tsv. Additional arguments including --help produced the same table. This entry has no parameter.",
      "baseCommand": [
        "taf-bioconductor-rnaseq",
        "rnaseq-runtime-info"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "capture.stdout contains a TSV header and 20 component/version rows, including R 4.6.0, Bioconductor 3.23, DESeq2 1.52.0 and tximport 1.40.0.",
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
          "doc": "capture.stdout contains a TSV header and 20 component/version rows, including R 4.6.0, Bioconductor 3.23, DESeq2 1.52.0 and tximport 1.40.0."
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
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_runtime_info.R"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json"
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
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/info/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_runtime_info.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/runtime-versions.tsv"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "capture.stdout contains a TSV header and 20 component/version rows, including R 4.6.0, Bioconductor 3.23, DESeq2 1.52.0 and tximport 1.40.0.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_runtime_info.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/info/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The tested query completed with empty stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_runtime_info.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/info/stdout.txt"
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
      "id": "#deseq2",
      "class": "CommandLineTool",
      "label": "Fit a differential expression model",
      "doc": "Give raw feature counts, matching metadata and an output directory. Use a contrast for an explicit numerator and denominator, or a coefficient for one fitted term. apeglm needs a coefficient. Use the design, comparison and shrinkage recorded in the manifest to interpret results.tsv.",
      "baseCommand": [
        "taf-bioconductor-rnaseq",
        "rnaseq-deseq2"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the rnaseq-deseq2 options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the helper's option names, types and documented defaults.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "counts",
          "label": "Raw counts matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--counts",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply raw counts for model fitting.\nValue: One TSV or CSV File with genes in rows, one feature ID column and samples in columns.\nIf omitted: The helper prints usage and exits 2.\nConditions: Use finite nonnegative raw counts, with sufficient replication and variation for the design. The helper rounds parsed numbers before constructing the DESeq2 dataset. Input feature IDs must be unique. DESeq2 can reject an unsuitable matrix or design.\nExample: Use counts.tsv with the six synthetic samples a1 through b3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--counts"
          }
        },
        {
          "id": "metadata",
          "label": "Sample information",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--metadata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Attach named metadata columns to the samples.\nValue: One TSV or CSV File with a header, a unique sample ID per row, and the columns needed for this task.\nIf omitted: A model fit requires metadata. The standalone PCA helper can use just the matrix.\nConditions: Sample IDs must match matrix column names after parsing. An all-numeric ID column containing 001 and 002 can become 1 and 2 before matching. Use identifiers that survive parsing. Rename ordinary metadata columns PC1 and PC2 before running. They collide with calculated score columns during merging and can leave partial output when plotting fails.\nExample: Use samples.tsv containing sample, condition and batch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--metadata"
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
            "position": 3,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose a dedicated directory for this run.\nValue: A new or empty directory path. For the declared CWL ports use a non-hidden relative directory one or two levels below the job.\nIf omitted: The helper prints usage and exits 2 when this required path is missing.\nConditions: The helper creates directories before reading the data. Input errors can leave a directory, and later errors can leave partial files. Read the final status.\nExample: Use de, imported or pca for the respective example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          }
        },
        {
          "id": "design",
          "label": "DESeq2 design formula",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--design",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Specify the variables used to fit the count model.\nValue: One R model formula as a single argument referring to metadata columns.\nIf omitted: The helper uses ~ condition.\nConditions: The design must be estimable with the selected samples. In the typed form enter the complete formula without adding shell quotes. The fixed encoder preserves its word boundaries. In a raw launcher test, a value containing ~ and a space was split during shell generation.\nExample: Use ~ batch + condition with samples.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--design"
          }
        },
        {
          "id": "contrast",
          "label": "Numerator and denominator comparison",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--contrast",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose an explicit comparison of two levels of one model factor.\nValue: One string in factor:numerator:denominator order. All three parts must be nonempty.\nIf omitted: Without a coefficient or contrast, DESeq2 selects its native default result.\nConditions: The numerator is compared to the denominator. If both selectors are supplied the coefficient chooses the result, but the helper still parses the contrast syntax. Check the command_args and parameters in the manifest.\nExample: Use condition:B:A to compare group B against A.",
          "taffish:cli": {
            "origin": "local",
            "long": "--contrast"
          }
        },
        {
          "id": "coef",
          "label": "Model coefficient",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--coef",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select one coefficient from resultsNames(dds).\nValue: One exact coefficient name for the fitted design.\nIf omitted: The helper uses the supplied contrast or the native default result.\nConditions: A coefficient takes precedence over a well-formed contrast. apeglm shrinkage requires this selector and a valid model coefficient.\nExample: Use condition_B_vs_A in the six-sample example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--coef"
          }
        },
        {
          "id": "sample_column",
          "label": "Sample ID heading",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--sample-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the metadata column used to match matrix columns.\nValue: One existing, case-sensitive column containing unique sample identifiers.\nIf omitted: The native helper selects sample.\nConditions: Every metadata sample must have a matching matrix column. With metadata, the helper selects and reorders the matrix by these rows. Extra matrix samples are excluded.\nExample: Use unit for custom-samples.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample-column"
          }
        },
        {
          "id": "gene_column",
          "label": "Matrix feature ID heading",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--gene-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the unique feature or gene identifiers in the matrix.\nValue: One case-sensitive column name.\nIf omitted: The helper looks for gene_id. When the selected name is absent, it uses column one.\nConditions: The other columns must be numeric with no missing values. A table reader may convert numeric-looking identifiers before they become text. The output matrix header uses the requested heading even when the input fell back to column one.\nExample: Use feature for custom-counts.tsv or labels.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene-column"
          }
        },
        {
          "id": "fit_type",
          "label": "Dispersion fit",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "parametric",
                "local",
                "mean"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--fit-type"
          },
          "doc": "Purpose: Pass a fitType to DESeq2 for dispersion estimation.\nValue: Choose parametric, local or mean in this fixed release. DESeq2 also names glmGamPoi, but the package is absent here. Its native fit exited 1 before producing analysis files.\nIf omitted: The helper requests parametric.\nConditions: DESeq2 can report fallback or data-dependent fitting warnings. The recorded requested fit_type and the stderr messages describe different parts of the run. The table of installed versions and the native glmGamPoi diagnostic document this package boundary.\nExample: Use local for the synthetic contrast or mean for the directory-reuse example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fit-type"
          }
        },
        {
          "id": "min_count",
          "label": "Minimum count for prefiltering",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--min-count"
          },
          "doc": "Purpose: Set the per-sample count threshold used before fitting.\nValue: An integer count compared using greater than or equal after rounding.\nIf omitted: The helper uses 1.\nConditions: A gene must reach this threshold in at least --min-samples samples. If fewer than two genes qualify the helper warns and fits all genes. Check the row IDs of normalized_counts.tsv and results.tsv.\nExample: Use 6 with min_samples set to 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-count"
          }
        },
        {
          "id": "min_samples",
          "label": "Samples meeting the count threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--min-samples"
          },
          "doc": "Purpose: Set how many samples must reach --min-count for a gene to pass the prefilter.\nValue: An integer number of samples.\nIf omitted: The helper uses 2.\nConditions: Filtering uses the aligned samples. If fewer than two genes survive it warns and retains the original set. This number describes prefiltering and does not determine the replication needed to fit a model.\nExample: Use 3 with min_count set to 6.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-samples"
          }
        },
        {
          "id": "lfc_shrink",
          "label": "Fold-change shrinkage",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "none",
                "ashr",
                "apeglm"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--lfc-shrink"
          },
          "doc": "Purpose: Select optional shrinkage of the fitted log fold change.\nValue: Use none, ashr or apeglm.\nIf omitted: The helper uses none.\nConditions: ashr accepts a result with a contrast or a coefficient. apeglm needs --coef for a named fitted coefficient. Read log2FoldChange and lfcSE in results.tsv together with the recorded method.\nExample: Use ashr for a contrast or apeglm with condition_B_vs_A.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lfc-shrink"
          }
        },
        {
          "id": "color_column",
          "label": "Colour the fitted-data PCA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--color-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose a column of the PCA score table for point colouring.\nValue: One existing column of pca.tsv.\nIf omitted: The helper initially selects the first variable named in the design.\nConditions: An unavailable column gives an uncoloured plot. The helper records explicit arguments in command_args. This setting affects the PCA graphic.\nExample: Use batch in the two-variable design.",
          "taffish:cli": {
            "origin": "local",
            "long": "--color-column"
          }
        },
        {
          "id": "force",
          "label": "Allow reuse of the output directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--force"
          },
          "doc": "Purpose: Write the helper's standard filenames in a populated destination.\nValue: A switch with no following value.\nIf omitted: The helper rejects a nonempty destination, including one containing a hidden file.\nConditions: Use a dedicated directory. Files with other names persist and recognizable old files can outlive a failed run. Inspect status and run.manifest.json.\nExample: Enable --force only for a deliberate refresh of your own output directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Help or a missing required argument prints the helper syntax to stdout. In normal analysis the named files contain the results. Read capture.stdout for any native progress output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "returned_results",
          "label": "Differential expression results",
          "doc": "One row per fitted gene with gene_id, baseMean, log2FoldChange, lfcSE and available test statistics, pvalue and padj. Rows with finite adjusted P values come before missing ones and are ordered by padj. Count available pvalue and padj separately. In the local-fit comparison, 96 genes had a pvalue and 73 had a padj. Under the all-gene fallback, the all-zero row had baseMean zero and five missing test values. In the two shrinkage examples the stat column was absent. The pvalue and padj columns matched the corresponding unshrunk comparison by gene_id. Read the method alongside log2FoldChange and lfcSE.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/results.tsv",
              "*/*/results.tsv"
            ]
          }
        },
        {
          "id": "returned_normalized",
          "label": "Normalized counts",
          "doc": "Rows are retained features and columns are aligned samples. Values are DESeq2 normalized counts. The first heading uses the requested gene column.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/normalized_counts.tsv",
              "*/*/normalized_counts.tsv"
            ]
          }
        },
        {
          "id": "returned_vst",
          "label": "Variance-stabilized expression",
          "doc": "The same fitted features and samples after varianceStabilizingTransformation with blind set to FALSE. The helper uses this matrix for the fitted-data PCA.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/vst_matrix.tsv",
              "*/*/vst_matrix.tsv"
            ]
          }
        },
        {
          "id": "returned_scores",
          "label": "Fitted-data PCA scores",
          "doc": "Contains sample, PC1, PC2 and joined metadata, computed from all retained VST rows. Read the row IDs, columns and design used for the fit.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/pca.tsv",
              "*/*/pca.tsv"
            ]
          }
        },
        {
          "id": "returned_plot",
          "label": "Fitted-data PCA plot",
          "doc": "A 6 by 4 inch PDF. The axis text reports explained variance. The selected colour column or initial design variable supplies colouring when present.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/pca_plot.pdf",
              "*/*/pca_plot.pdf"
            ]
          }
        },
        {
          "id": "returned_ma",
          "label": "Mean versus fold change plot",
          "doc": "A 6 by 4 inch PDF plotting baseMean + 1 on a log10 axis against log2FoldChange. The helper marks nonmissing padj < 0.05. Inspect the exit status and per-row values before using a graphic left by an incomplete run. Check numerical estimates and missing adjusted P values in results.tsv.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/ma_plot.pdf",
              "*/*/ma_plot.pdf"
            ]
          }
        },
        {
          "id": "returned_versions",
          "label": "Package versions",
          "doc": "Tab-separated component and version rows for this helper.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/versions.tsv",
              "*/*/versions.tsv"
            ]
          }
        },
        {
          "id": "returned_manifest",
          "label": "Run parameters and file names",
          "doc": "The JSON records native arguments, UTC creation time, input paths, output basenames, parameters and runtime versions. Read it beside the actual files from the same completed run.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/run.manifest.json",
              "*/*/run.manifest.json"
            ]
          }
        },
        {
          "id": "returned_session",
          "label": "R session information",
          "doc": "Text report of the R version, platform, locale and packages in this invocation.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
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
          "doc": "Help or a missing required argument prints the helper syntax to stdout. In normal analysis the named files contain the results. Read capture.stdout for any native progress output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Library messages, warnings and failures are in stderr. A nonempty destination is rejected unless force was requested. Later errors may leave a directory or partial files. Check the exit status. An ordinary metadata column called PC1 conflicted with the computed coordinate. The helper wrote score data and a partial PDF before the plot failed, leaving no final manifest. Choose data column names distinct from PC1 and PC2."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The file ports collect the helper's exact known filenames at one or two non-hidden levels below the job directory. Other output paths require separate retrieval. A failed or forced run can leave preexisting or partial files. Stderr stays in the runner log."
        ],
        "basis": "All options declared by this release's installed helper and its optparse help are represented. Content validation, data-dependent model behavior, input file associations and native library warnings also require inspecting the supplied resources and output."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_deseq2.R"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json"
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
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "design"
              },
              {
                "input": "contrast"
              },
              {
                "input": "coef"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "fit_type"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_samples"
              },
              {
                "input": "lfc_shrink"
              },
              {
                "input": "color_column"
              },
              {
                "input": "force"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "apeglm-needs-coef",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "coef"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "coef"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Supply a fitted coefficient name when requesting apeglm shrinkage.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_deseq2.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_common.R"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "lfc_shrink"
              },
              "value": "apeglm"
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the rnaseq-deseq2 options",
            "doc": "Print the helper's option names, types and documented defaults. Read the installed helper usage in capture.stdout.",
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
                "doc": "Print the helper's option names, types and documented defaults. Read the installed helper usage in capture.stdout.",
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
                          "input": "counts"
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
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "design"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "contrast"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "coef"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "sample_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "gene_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fit_type"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "min_count"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "min_samples"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "lfc_shrink"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "color_column"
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-help",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-help/stdout.txt"
            ]
          },
          {
            "key": "default",
            "label": "Fit a condition model to raw counts",
            "doc": "Give the raw count matrix, matching sample metadata and a fresh directory. With the illustrated A and B groups the default condition design can be fitted. Read the fitted table in results.tsv. Check how the result was selected before interpreting its sign. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "color_column"
              },
              {
                "input": "fit_type"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_samples"
              },
              {
                "input": "sample_column"
              }
            ],
            "common": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the raw count matrix, matching sample metadata and a fresh directory. With the illustrated A and B groups the default condition design can be fitted. Read the fitted table in results.tsv. Check how the result was selected before interpreting its sign. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "counts"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "de"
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
                        "input": "counts"
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "design"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "contrast"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "coef"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "lfc_shrink"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/normalized_counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/pca.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/results.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/vst_matrix.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-results",
              "file-normalized",
              "file-vst",
              "file-scores",
              "file-plot",
              "file-ma",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/vst_matrix.tsv"
            ]
          },
          {
            "key": "contrast",
            "label": "Compare two condition levels",
            "doc": "Select condition:B:A. This fits the chosen design and compares B to A. The example uses local dispersion fitting. It returns 96 fitted genes, all 96 with pvalue and 73 with padj. The remaining 23 carry NA in padj. Read gene_id, log2FoldChange, pvalue and padj together. For f001 the B:A log2FoldChange is about 0.44045. Reversing the contrast changes its sign. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "contrast"
              },
              {
                "input": "fit_type"
              },
              {
                "input": "color_column"
              },
              {
                "input": "design"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "lfc_shrink"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_samples"
              },
              {
                "input": "sample_column"
              }
            ],
            "common": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "contrast"
              },
              {
                "input": "fit_type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select condition:B:A. This fits the chosen design and compares B to A. The example uses local dispersion fitting. It returns 96 fitted genes, all 96 with pvalue and 73 with padj. The remaining 23 carry NA in padj. Read gene_id, log2FoldChange, pvalue and padj together. For f001 the B:A log2FoldChange is about 0.44045. Reversing the contrast changes its sign. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "counts"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "de"
                  },
                  {
                    "ref": {
                      "input": "contrast"
                    },
                    "value": "condition:B:A"
                  },
                  {
                    "ref": {
                      "input": "fit_type"
                    },
                    "value": "local"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-contrast",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "counts"
                      }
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
                            "input": "contrast"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "contrast"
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
                          "input": "coef"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/normalized_counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/pca.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/results.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/vst_matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-fallback-filter/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-results",
              "file-normalized",
              "file-vst",
              "file-scores",
              "file-plot",
              "file-ma",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-contrast/outputs/de/vst_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-fallback-filter/stderr.txt"
            ]
          },
          {
            "key": "coefficient",
            "label": "Read one fitted coefficient",
            "doc": "Enter condition_B_vs_A for this fitted design. The name must exist in resultsNames(dds). Inspect the coefficient and fit recorded in the manifest and read the corresponding result table. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "coef"
              },
              {
                "input": "fit_type"
              },
              {
                "input": "color_column"
              },
              {
                "input": "design"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "lfc_shrink"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_samples"
              },
              {
                "input": "sample_column"
              }
            ],
            "common": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "coef"
              },
              {
                "input": "fit_type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enter condition_B_vs_A for this fitted design. The name must exist in resultsNames(dds). Inspect the coefficient and fit recorded in the manifest and read the corresponding result table. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "counts"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "de"
                  },
                  {
                    "ref": {
                      "input": "coef"
                    },
                    "value": "condition_B_vs_A"
                  },
                  {
                    "ref": {
                      "input": "fit_type"
                    },
                    "value": "local"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-coefficient",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "counts"
                      }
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
                            "input": "coef"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "coef"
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
                          "input": "contrast"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/normalized_counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/pca.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/results.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/vst_matrix.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-results",
              "file-normalized",
              "file-vst",
              "file-scores",
              "file-plot",
              "file-ma",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-coefficient/outputs/de/vst_matrix.tsv"
            ]
          },
          {
            "key": "ashr",
            "label": "Shrink a contrast with ashr",
            "doc": "Use ashr shrinkage with the explicit condition contrast. Read the reported effect estimates and uncertainty in results.tsv and verify the selected method in the manifest. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "contrast"
              },
              {
                "input": "lfc_shrink"
              },
              {
                "input": "fit_type"
              },
              {
                "input": "color_column"
              },
              {
                "input": "design"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_samples"
              },
              {
                "input": "sample_column"
              }
            ],
            "common": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "contrast"
              },
              {
                "input": "lfc_shrink"
              },
              {
                "input": "fit_type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use ashr shrinkage with the explicit condition contrast. Read the reported effect estimates and uncertainty in results.tsv and verify the selected method in the manifest. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "counts"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "de"
                  },
                  {
                    "ref": {
                      "input": "contrast"
                    },
                    "value": "condition:B:A"
                  },
                  {
                    "ref": {
                      "input": "lfc_shrink"
                    },
                    "value": "ashr"
                  },
                  {
                    "ref": {
                      "input": "fit_type"
                    },
                    "value": "local"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ashr",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "counts"
                      }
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
                            "input": "lfc_shrink"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "lfc_shrink"
                          },
                          "value": "ashr"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "contrast"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "contrast"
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
                          "input": "coef"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/normalized_counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/pca.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/results.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/vst_matrix.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-results",
              "file-normalized",
              "file-vst",
              "file-scores",
              "file-plot",
              "file-ma",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-ashr/outputs/de/vst_matrix.tsv"
            ]
          },
          {
            "key": "apeglm",
            "label": "Shrink a named coefficient with apeglm",
            "doc": "Choose apeglm and identify the exact fitted coefficient. Supply both options for this method. Read results.tsv and the coef and lfc_shrink parameters together. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "coef"
              },
              {
                "input": "lfc_shrink"
              },
              {
                "input": "fit_type"
              },
              {
                "input": "color_column"
              },
              {
                "input": "contrast"
              },
              {
                "input": "design"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_samples"
              },
              {
                "input": "sample_column"
              }
            ],
            "common": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "coef"
              },
              {
                "input": "lfc_shrink"
              },
              {
                "input": "fit_type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose apeglm and identify the exact fitted coefficient. Supply both options for this method. Read results.tsv and the coef and lfc_shrink parameters together. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "counts"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "de"
                  },
                  {
                    "ref": {
                      "input": "coef"
                    },
                    "value": "condition_B_vs_A"
                  },
                  {
                    "ref": {
                      "input": "lfc_shrink"
                    },
                    "value": "apeglm"
                  },
                  {
                    "ref": {
                      "input": "fit_type"
                    },
                    "value": "local"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-apeglm",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "counts"
                      }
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
                            "input": "lfc_shrink"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "lfc_shrink"
                          },
                          "value": "apeglm"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "coef"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "coef"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/normalized_counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/pca.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/results.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/vst_matrix.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-results",
              "file-normalized",
              "file-vst",
              "file-scores",
              "file-plot",
              "file-ma",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-apeglm/outputs/de/vst_matrix.tsv"
            ]
          },
          {
            "key": "design",
            "label": "Fit a model with an explicit design",
            "doc": "Supply custom ID headings and the formula ~ batch + condition as one typed value. This example applies count and sample thresholds and colours the PCA by batch. Its extra count-matrix column is excluded when matched to the six metadata rows. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "design"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_samples"
              },
              {
                "input": "color_column"
              },
              {
                "input": "fit_type"
              },
              {
                "input": "coef"
              },
              {
                "input": "contrast"
              },
              {
                "input": "force"
              },
              {
                "input": "lfc_shrink"
              }
            ],
            "common": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "design"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_samples"
              },
              {
                "input": "color_column"
              },
              {
                "input": "fit_type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply custom ID headings and the formula ~ batch + condition as one typed value. This example applies count and sample thresholds and colours the PCA by batch. Its extra count-matrix column is excluded when matched to the six metadata rows. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "counts"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom-counts.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom-samples.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "de"
                  },
                  {
                    "ref": {
                      "input": "design"
                    },
                    "value": "~ batch + condition"
                  },
                  {
                    "ref": {
                      "input": "gene_column"
                    },
                    "value": "feature"
                  },
                  {
                    "ref": {
                      "input": "sample_column"
                    },
                    "value": "unit"
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 6
                  },
                  {
                    "ref": {
                      "input": "min_samples"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "color_column"
                    },
                    "value": "batch"
                  },
                  {
                    "ref": {
                      "input": "fit_type"
                    },
                    "value": "local"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-design",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "counts"
                      }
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
                            "input": "design"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "design"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom-counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom-samples.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/normalized_counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/pca.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/results.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/vst_matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/result.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-controls-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-results",
              "file-normalized",
              "file-vst",
              "file-scores",
              "file-plot",
              "file-ma",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom-counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom-samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-design/outputs/de/vst_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/launcher-02/result.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-controls-01/observations.json"
            ]
          },
          {
            "key": "force",
            "label": "Refresh a fitted-model result directory",
            "doc": "Use a directory reserved for this analysis and enable force. Existing standard outputs can be replaced, while unrelated files survive. Verify the outputs of the current completed run. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "force"
              },
              {
                "input": "fit_type"
              },
              {
                "input": "coef"
              },
              {
                "input": "color_column"
              },
              {
                "input": "contrast"
              },
              {
                "input": "design"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "lfc_shrink"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_samples"
              },
              {
                "input": "sample_column"
              }
            ],
            "common": [
              {
                "input": "counts"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "force"
              },
              {
                "input": "fit_type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a directory reserved for this analysis and enable force. Existing standard outputs can be replaced, while unrelated files survive. Verify the outputs of the current completed run. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "counts"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "de"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fit_type"
                    },
                    "value": "mean"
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
                        "input": "counts"
                      }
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
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/normalized_counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/pca.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/results.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/vst_matrix.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-results",
              "file-normalized",
              "file-vst",
              "file-scores",
              "file-plot",
              "file-ma",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-force/outputs/de/vst_matrix.tsv"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Help or a missing required argument prints the helper syntax to stdout. In normal analysis the named files contain the results. Read capture.stdout for any native progress output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_deseq2.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_common.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Library messages, warnings and failures are in stderr. A nonempty destination is rejected unless force was requested. Later errors may leave a directory or partial files. Check the exit status. An ordinary metadata column called PC1 conflicted with the computed coordinate. The helper wrote score data and a partial PDF before the plot failed, leaving no final manifest. Choose data column names distinct from PC1 and PC2.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_deseq2.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_common.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-help/stdout.txt"
            ]
          },
          {
            "key": "query-help",
            "label": "Read the rnaseq-deseq2 options",
            "doc": "Read the installed helper usage in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-help/stdout.txt"
            ]
          },
          {
            "key": "file-results",
            "label": "Differential expression results",
            "doc": "One row per fitted gene with gene_id, baseMean, log2FoldChange, lfcSE and available test statistics, pvalue and padj. Rows with finite adjusted P values come before missing ones and are ordered by padj. Count available pvalue and padj separately. In the local-fit comparison, 96 genes had a pvalue and 73 had a padj. Under the all-gene fallback, the all-zero row had baseMean zero and five missing test values. In the two shrinkage examples the stat column was absent. The pvalue and padj columns matched the corresponding unshrunk comparison by gene_id. Read the method alongside log2FoldChange and lfcSE. Read results.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/vst_matrix.tsv"
            ],
            "output": "returned_results"
          },
          {
            "key": "file-normalized",
            "label": "Normalized counts",
            "doc": "Rows are retained features and columns are aligned samples. Values are DESeq2 normalized counts. The first heading uses the requested gene column. Read normalized_counts.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/vst_matrix.tsv"
            ],
            "output": "returned_normalized"
          },
          {
            "key": "file-vst",
            "label": "Variance-stabilized expression",
            "doc": "The same fitted features and samples after varianceStabilizingTransformation with blind set to FALSE. The helper uses this matrix for the fitted-data PCA. Read vst_matrix.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/vst_matrix.tsv"
            ],
            "output": "returned_vst"
          },
          {
            "key": "file-scores",
            "label": "Fitted-data PCA scores",
            "doc": "Contains sample, PC1, PC2 and joined metadata, computed from all retained VST rows. Read the row IDs, columns and design used for the fit. Read pca.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/vst_matrix.tsv"
            ],
            "output": "returned_scores"
          },
          {
            "key": "file-plot",
            "label": "Fitted-data PCA plot",
            "doc": "A 6 by 4 inch PDF. The axis text reports explained variance. The selected colour column or initial design variable supplies colouring when present. Read pca_plot.pdf in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/vst_matrix.tsv"
            ],
            "output": "returned_plot"
          },
          {
            "key": "file-ma",
            "label": "Mean versus fold change plot",
            "doc": "A 6 by 4 inch PDF plotting baseMean + 1 on a log10 axis against log2FoldChange. The helper marks nonmissing padj < 0.05. Inspect the exit status and per-row values before using a graphic left by an incomplete run. Check numerical estimates and missing adjusted P values in results.tsv. Read ma_plot.pdf in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/vst_matrix.tsv"
            ],
            "output": "returned_ma"
          },
          {
            "key": "file-versions",
            "label": "Package versions",
            "doc": "Tab-separated component and version rows for this helper. Read versions.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/vst_matrix.tsv"
            ],
            "output": "returned_versions"
          },
          {
            "key": "file-manifest",
            "label": "Run parameters and file names",
            "doc": "The JSON records native arguments, UTC creation time, input paths, output basenames, parameters and runtime versions. Read it beside the actual files from the same completed run. Read run.manifest.json in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/vst_matrix.tsv"
            ],
            "output": "returned_manifest"
          },
          {
            "key": "file-session",
            "label": "R session information",
            "doc": "Text report of the R version, platform, locale and packages in this invocation. Read sessionInfo.txt in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/normalized_counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/pca.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/results.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/deseq2-default/outputs/de/vst_matrix.tsv"
            ],
            "output": "returned_session"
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
      "id": "#tximport",
      "class": "CommandLineTool",
      "label": "Summarize local transcript quantifications",
      "doc": "Give a manifest of sample IDs and files, the quantification files it references, a transcript-to-gene map, and an output directory. Choose the reader that matches the files. Relative paths are resolved beside the staged manifest. The example File objects carry their local companions. Inspect inputs.files in run.manifest.json.",
      "baseCommand": [
        "taf-bioconductor-rnaseq",
        "rnaseq-tximport"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the rnaseq-tximport options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the helper's option names, types and documented defaults.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "samples",
          "label": "Quantification file manifest",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--samples",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: List sample IDs and the quantification file for each sample.\nValue: One TSV or CSV File with a header, unique sample identifiers and one local quantification path in each row.\nIf omitted: The helper prints usage and exits 2.\nConditions: Relative paths resolve against the manifest directory. Supply each referenced file with this File as secondaryFiles in a CWL job, preserving names and relative directories. A staged manifest alone cannot supply these bytes. For nested layouts attach the matching directories.\nExample: Use quant-list.tsv accompanied by one.sf and two.sf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samples"
          }
        },
        {
          "id": "tx2gene",
          "label": "Transcript to gene mapping",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--tx2gene",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map transcript identifiers from the quantifications to gene identifiers.\nValue: One TSV or CSV File with at least the transcript and gene columns.\nIf omitted: The helper prints usage and exits 2.\nConditions: Use one gene assignment per transcript. The default names are tx_id and gene_id. If either heading is absent the helper uses columns one and two. Missing transcripts can be dropped with a stderr message and exit 0. For duplicate transcript rows the first assignment won in the release control. Reversing the rows changed the counts. Check the mapping and sample totals before comparing genes.\nExample: Use mapping.tsv with t1 and t2 mapped to g1 and t3 mapped to g2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tx2gene"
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
            "position": 3,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose a dedicated directory for this run.\nValue: A new or empty directory path. For the declared CWL ports use a non-hidden relative directory one or two levels below the job.\nIf omitted: The helper prints usage and exits 2 when this required path is missing.\nConditions: The helper creates directories before reading the data. Input errors can leave a directory, and later errors can leave partial files. Read the final status.\nExample: Use de, imported or pca for the respective example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          }
        },
        {
          "id": "type",
          "label": "Quantification format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "none",
                "salmon",
                "sailfish",
                "alevin",
                "piscem",
                "oarfish",
                "kallisto",
                "rsem",
                "stringtie"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--type"
          },
          "doc": "Purpose: Identify the input file format for the installed tximport reader.\nValue: Select a case-sensitive reader. The common examples exercise salmon, kallisto and rsem. The native library also lists none, sailfish, alevin, piscem, oarfish and stringtie. Library-level availability alone does not establish that this wrapper supplies the extra arguments or dependencies for those readers.\nIf omitted: The helper uses salmon.\nConditions: The chosen reader determines required columns and may impose further file-format or package requirements. Two tested Salmon quantifications with identical transcript IDs in different row orders were rejected. Check transcript IDs and ordering across the files. This helper imports existing estimates. Supply those files separately.\nExample: Use salmon for one.sf and two.sf or kallisto for the two abundance TSV files.",
          "taffish:cli": {
            "origin": "local",
            "long": "--type"
          }
        },
        {
          "id": "sample_column",
          "label": "Sample ID column in the manifest",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--sample-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the column naming each quantified sample.\nValue: One existing, case-sensitive column with unique identifiers.\nIf omitted: The helper uses sample.\nConditions: Duplicate parsed IDs stop the run. These values become matrix column names in the order of the manifest rows.\nExample: Use unit for quant-custom.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample-column"
          }
        },
        {
          "id": "file_column",
          "label": "Quantification path column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--file-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the manifest column holding quantification paths.\nValue: One existing, case-sensitive heading.\nIf omitted: The helper uses file.\nConditions: Relative paths are interpreted from the input manifest. samples.resolved.tsv echoes the parsed sample table. Read inputs.files in run.manifest.json for the paths actually passed to tximport.\nExample: Use path for quant-custom.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--file-column"
          }
        },
        {
          "id": "tx_column",
          "label": "Transcript heading",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--tx-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the transcript identifier column of the mapping table.\nValue: One column heading.\nIf omitted: The helper looks for tx_id.\nConditions: If either mapping heading is missing both choices fall back to columns one and two. Values must match transcript identifiers read by the selected format.\nExample: Use transcript with map-alt.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tx-column"
          }
        },
        {
          "id": "gene_column",
          "label": "Gene heading",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--gene-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the target gene ID in the mapping table and the heading of output matrices.\nValue: One column heading.\nIf omitted: The helper looks for gene_id.\nConditions: If either mapping heading is missing both fall back to the first two columns. RSEM isoform records can contain their own gene IDs. In the checked run the external mapping selected the summarized genes. The requested gene heading is written as the first header of counts.tsv, abundance.tsv and length.tsv.\nExample: Use feature with map-alt.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene-column"
          }
        },
        {
          "id": "abundance",
          "label": "Counts derived from abundance",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "no",
                "scaledTPM",
                "lengthScaledTPM"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--counts-from-abundance"
          },
          "doc": "Purpose: Choose the native tximport countsFromAbundance transformation.\nValue: Use no, scaledTPM or lengthScaledTPM for the illustrated gene-level outputs.\nIf omitted: The helper uses no and imports estimated counts.\nConditions: scaledTPM and lengthScaledTPM compute different count estimates from abundance. Check counts.tsv, abundance.tsv, length.tsv and the stored method. dtuScaledTPM requires a transcript-level mode that this helper does not expose.\nExample: Use scaledTPM in the abundance-derived count example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--counts-from-abundance"
          }
        },
        {
          "id": "ignore_version",
          "label": "Ignore transcript version suffixes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--ignore-tx-version"
          },
          "doc": "Purpose: Allow version-suffixed transcript identifiers to match unversioned mapping entries.\nValue: A switch with no following value.\nIf omitted: The helper leaves version suffixes in place.\nConditions: Use when the input IDs truly refer to the same transcripts across the two files. Verify output gene identifiers and imported counts.\nExample: Enable --ignore-tx-version for t1.1, t2.1 and t3.2 with the unversioned mapping.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-tx-version"
          }
        },
        {
          "id": "force",
          "label": "Allow reuse of the output directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--force"
          },
          "doc": "Purpose: Write the helper's standard filenames in a populated destination.\nValue: A switch with no following value.\nIf omitted: The helper rejects a nonempty destination, including one containing a hidden file.\nConditions: Use a dedicated directory. Files with other names persist and recognizable old files can outlive a failed run. Inspect status and run.manifest.json.\nExample: Enable --force only for a deliberate refresh of your own output directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Help or a missing required argument prints the helper syntax to stdout. In normal analysis the named files contain the results. Read capture.stdout for any native progress output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "returned_counts",
          "label": "Gene counts",
          "doc": "One row per summarized feature and one column per ordered sample. With countsFromAbundance no these are imported estimated counts, which can be nonintegral. With an incomplete mapping the two test totals were 40 and 71 across retained genes, compared with 100 and 100 for the full map. Both abundance-derived count methods used the retained totals. Check the mapping warning, method, counts and gene IDs.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/counts.tsv",
              "*/*/counts.tsv"
            ]
          }
        },
        {
          "id": "returned_abundance",
          "label": "Gene abundance",
          "doc": "Sample columns hold the abundance reported by tximport for each summarized feature. With a partial mapping the two checked samples summed to 600000 and 700000 TPM. Read the gene rows actually retained before treating a column total as one million.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/abundance.tsv",
              "*/*/abundance.tsv"
            ]
          }
        },
        {
          "id": "returned_lengths",
          "label": "Effective gene lengths",
          "doc": "Effective gene lengths summarized from transcript lengths and abundances for each sample. They can vary by sample.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/length.tsv",
              "*/*/length.tsv"
            ]
          }
        },
        {
          "id": "returned_object",
          "label": "Serialized import result",
          "doc": "An RDS serialization of the native tximport list. Use readRDS in a trusted R environment to inspect its matrices and transformation settings.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/tximport.rds",
              "*/*/tximport.rds"
            ]
          }
        },
        {
          "id": "returned_samples",
          "label": "Sample manifest as read",
          "doc": "The helper writes the parsed input table, including its original relative path strings. The absolute paths actually passed to tximport appear in run.manifest.json under inputs.files.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/samples.resolved.tsv",
              "*/*/samples.resolved.tsv"
            ]
          }
        },
        {
          "id": "returned_versions",
          "label": "Package versions",
          "doc": "Tab-separated component and version rows for this helper.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/versions.tsv",
              "*/*/versions.tsv"
            ]
          }
        },
        {
          "id": "returned_manifest",
          "label": "Run parameters and file names",
          "doc": "The JSON records native arguments, UTC creation time, input paths, output basenames, parameters and runtime versions. Read it beside the actual files from the same completed run.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/run.manifest.json",
              "*/*/run.manifest.json"
            ]
          }
        },
        {
          "id": "returned_session",
          "label": "R session information",
          "doc": "Text report of the R version, platform, locale and packages in this invocation.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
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
          "doc": "Help or a missing required argument prints the helper syntax to stdout. In normal analysis the named files contain the results. Read capture.stdout for any native progress output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Library messages, warnings and failures are in stderr. A nonempty destination is rejected unless force was requested. Later errors may leave a directory or partial files. Check the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The file ports collect the helper's exact known filenames at one or two non-hidden levels below the job directory. Other output paths require separate retrieval. A failed or forced run can leave preexisting or partial files. Stderr stays in the runner log."
        ],
        "basis": "All options declared by this release's installed helper and its optparse help are represented. Content validation, data-dependent model behavior, input file associations and native library warnings also require inspecting the supplied resources and output."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_tximport.R"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json"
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
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "type"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "file_column"
              },
              {
                "input": "tx_column"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "abundance"
              },
              {
                "input": "ignore_version"
              },
              {
                "input": "force"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the rnaseq-tximport options",
            "doc": "Print the helper's option names, types and documented defaults. Read the installed helper usage in capture.stdout.",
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
                "doc": "Print the helper's option names, types and documented defaults. Read the installed helper usage in capture.stdout.",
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
                          "input": "samples"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "tx2gene"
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
                          "input": "type"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "sample_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "file_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "tx_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "gene_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "abundance"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "ignore_version"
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-help",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-help/stdout.txt"
            ]
          },
          {
            "key": "salmon",
            "label": "Summarize Salmon estimates by gene",
            "doc": "Stage quant-list.tsv together with one.sf and two.sf and supply mapping.tsv. The manifest order gives columns sA and sB. For this artificial input the g1 counts are 50 and 90, and g2 counts are 10 and 4. Read counts.tsv for estimated counts, abundance.tsv for abundance and length.tsv for effective lengths. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "abundance"
              },
              {
                "input": "file_column"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "ignore_version"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "tx_column"
              },
              {
                "input": "type"
              }
            ],
            "common": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stage quant-list.tsv together with one.sf and two.sf and supply mapping.tsv. The manifest order gives columns sA and sB. For this artificial input the g1 counts are 50 and 90, and g2 counts are 10 and 4. Read counts.tsv for estimated counts, abundance.tsv for abundance and length.tsv for effective lengths. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "quant-list.tsv",
                      "secondaryFiles": [
                        {
                          "class": "File",
                          "location": "one.sf"
                        },
                        {
                          "class": "File",
                          "location": "two.sf"
                        }
                      ]
                    }
                  },
                  {
                    "ref": {
                      "input": "tx2gene"
                    },
                    "value": {
                      "class": "File",
                      "location": "mapping.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "imported"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-salmon",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "samples"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tx2gene"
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
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "type"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "type"
                          },
                          "value": "salmon"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/abundance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/length.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/samples.resolved.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/tximport.rds",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/independent/native-own-02/review-tx-partial/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/independent/native-own-02/review-tx-dupe/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-counts",
              "file-abundance",
              "file-lengths",
              "file-object",
              "file-samples",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/independent/native-own-02/review-tx-partial/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/independent/native-own-02/review-tx-dupe/stderr.txt"
            ]
          },
          {
            "key": "kallisto",
            "label": "Import tabular Kallisto abundance files",
            "doc": "Provide the sample table and both Kallisto TSVs with target_id, length, eff_length, est_counts and tpm, along with the mapping file. Select kallisto. Check output gene IDs and per-sample count totals. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "type"
              },
              {
                "input": "abundance"
              },
              {
                "input": "file_column"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "ignore_version"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "tx_column"
              }
            ],
            "common": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the sample table and both Kallisto TSVs with target_id, length, eff_length, est_counts and tpm, along with the mapping file. Select kallisto. Check output gene IDs and per-sample count totals. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "kallisto.tsv",
                      "secondaryFiles": [
                        {
                          "class": "File",
                          "location": "alpha.tsv"
                        },
                        {
                          "class": "File",
                          "location": "beta.tsv"
                        }
                      ]
                    }
                  },
                  {
                    "ref": {
                      "input": "tx2gene"
                    },
                    "value": {
                      "class": "File",
                      "location": "mapping.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "imported"
                  },
                  {
                    "ref": {
                      "input": "type"
                    },
                    "value": "kallisto"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-kallisto",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "samples"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tx2gene"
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
                            "input": "type"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "type"
                          },
                          "value": "kallisto"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/kallisto.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/alpha.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/beta.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/abundance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/length.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/samples.resolved.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/tximport.rds",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-counts",
              "file-abundance",
              "file-lengths",
              "file-object",
              "file-samples",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/kallisto.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/alpha.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/beta.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-kallisto/outputs/imported/versions.tsv"
            ]
          },
          {
            "key": "rsem",
            "label": "Import RSEM isoform estimates",
            "doc": "Provide the sample table, both RSEM isoform results and a mapping table. Select rsem. The release summarized by the supplied external mapping even when the RSEM files carried different gene IDs. Compare that mapping and the returned gene rows. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "type"
              },
              {
                "input": "abundance"
              },
              {
                "input": "file_column"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "ignore_version"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "tx_column"
              }
            ],
            "common": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the sample table, both RSEM isoform results and a mapping table. Select rsem. The release summarized by the supplied external mapping even when the RSEM files carried different gene IDs. Compare that mapping and the returned gene rows. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "rsem.tsv",
                      "secondaryFiles": [
                        {
                          "class": "File",
                          "location": "alpha.isoforms.results"
                        },
                        {
                          "class": "File",
                          "location": "beta.isoforms.results"
                        }
                      ]
                    }
                  },
                  {
                    "ref": {
                      "input": "tx2gene"
                    },
                    "value": {
                      "class": "File",
                      "location": "mapping.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "imported"
                  },
                  {
                    "ref": {
                      "input": "type"
                    },
                    "value": "rsem"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rsem",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "samples"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tx2gene"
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
                            "input": "type"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "type"
                          },
                          "value": "rsem"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/rsem.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/alpha.isoforms.results",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/beta.isoforms.results",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/abundance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/length.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/samples.resolved.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/tximport.rds",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-counts",
              "file-abundance",
              "file-lengths",
              "file-object",
              "file-samples",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/rsem.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/alpha.isoforms.results",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/beta.isoforms.results",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-rsem/outputs/imported/versions.tsv"
            ]
          },
          {
            "key": "scaled",
            "label": "Create counts from scaled abundances",
            "doc": "Select scaledTPM and supply the manifest, local quantifications and mapping. Read counts.tsv with abundance.tsv and the recorded counts_from_abundance method. For the first sample the unscaled g1 count is 50. The scaled estimate is about 48.20. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "type"
              },
              {
                "input": "abundance"
              },
              {
                "input": "file_column"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "ignore_version"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "tx_column"
              }
            ],
            "common": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "type"
              },
              {
                "input": "abundance"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select scaledTPM and supply the manifest, local quantifications and mapping. Read counts.tsv with abundance.tsv and the recorded counts_from_abundance method. For the first sample the unscaled g1 count is 50. The scaled estimate is about 48.20. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "quant-list.tsv",
                      "secondaryFiles": [
                        {
                          "class": "File",
                          "location": "one.sf"
                        },
                        {
                          "class": "File",
                          "location": "two.sf"
                        }
                      ]
                    }
                  },
                  {
                    "ref": {
                      "input": "tx2gene"
                    },
                    "value": {
                      "class": "File",
                      "location": "mapping.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "imported"
                  },
                  {
                    "ref": {
                      "input": "type"
                    },
                    "value": "salmon"
                  },
                  {
                    "ref": {
                      "input": "abundance"
                    },
                    "value": "scaledTPM"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-scaled",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "samples"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tx2gene"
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
                            "input": "abundance"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "abundance"
                          },
                          "value": "scaledTPM"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/abundance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/length.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/samples.resolved.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/tximport.rds",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-counts",
              "file-abundance",
              "file-lengths",
              "file-object",
              "file-samples",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-scaled/outputs/imported/versions.tsv"
            ]
          },
          {
            "key": "length-scaled",
            "label": "Create length-scaled counts",
            "doc": "Use lengthScaledTPM to compute counts from abundance with across-sample feature lengths. Compare the result with counts.tsv from an unscaled import of the same two quantifications. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "abundance"
              },
              {
                "input": "file_column"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "ignore_version"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "tx_column"
              },
              {
                "input": "type"
              }
            ],
            "common": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "abundance"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use lengthScaledTPM to compute counts from abundance with across-sample feature lengths. Compare the result with counts.tsv from an unscaled import of the same two quantifications. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "quant-list.tsv",
                      "secondaryFiles": [
                        {
                          "class": "File",
                          "location": "one.sf"
                        },
                        {
                          "class": "File",
                          "location": "two.sf"
                        }
                      ]
                    }
                  },
                  {
                    "ref": {
                      "input": "tx2gene"
                    },
                    "value": {
                      "class": "File",
                      "location": "mapping.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "imported"
                  },
                  {
                    "ref": {
                      "input": "abundance"
                    },
                    "value": "lengthScaledTPM"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-length-scaled",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "samples"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tx2gene"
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
                            "input": "abundance"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "abundance"
                          },
                          "value": "lengthScaledTPM"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/abundance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/length.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/samples.resolved.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/tximport.rds",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-counts",
              "file-abundance",
              "file-lengths",
              "file-object",
              "file-samples",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-length-scaled/outputs/imported/versions.tsv"
            ]
          },
          {
            "key": "versions",
            "label": "Match versioned transcript names",
            "doc": "Use the two versioned Salmon files and unversioned mapping.tsv with ignore-tx-version enabled. Compare the resulting gene rows and verify the requested matching setting. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "ignore_version"
              },
              {
                "input": "abundance"
              },
              {
                "input": "file_column"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "tx_column"
              },
              {
                "input": "type"
              }
            ],
            "common": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "ignore_version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the two versioned Salmon files and unversioned mapping.tsv with ignore-tx-version enabled. Compare the resulting gene rows and verify the requested matching setting. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "quant-version.tsv",
                      "secondaryFiles": [
                        {
                          "class": "File",
                          "location": "one-version.sf"
                        },
                        {
                          "class": "File",
                          "location": "two-version.sf"
                        }
                      ]
                    }
                  },
                  {
                    "ref": {
                      "input": "tx2gene"
                    },
                    "value": {
                      "class": "File",
                      "location": "mapping.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "imported"
                  },
                  {
                    "ref": {
                      "input": "ignore_version"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-versions",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "samples"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tx2gene"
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
                            "input": "ignore_version"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "ignore_version"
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
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-version.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one-version.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two-version.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/abundance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/length.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/samples.resolved.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/tximport.rds",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-counts",
              "file-abundance",
              "file-lengths",
              "file-object",
              "file-samples",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-version.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one-version.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two-version.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-versions/outputs/imported/versions.tsv"
            ]
          },
          {
            "key": "columns",
            "label": "Select custom sample and mapping headings",
            "doc": "Set unit and path for the manifest and transcript and feature for the mapping. Read the first column heading in counts.tsv and the echoed input paths in samples.resolved.tsv. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "file_column"
              },
              {
                "input": "tx_column"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "abundance"
              },
              {
                "input": "force"
              },
              {
                "input": "ignore_version"
              },
              {
                "input": "type"
              }
            ],
            "common": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "file_column"
              },
              {
                "input": "tx_column"
              },
              {
                "input": "gene_column"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set unit and path for the manifest and transcript and feature for the mapping. Read the first column heading in counts.tsv and the echoed input paths in samples.resolved.tsv. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "quant-custom.tsv",
                      "secondaryFiles": [
                        {
                          "class": "File",
                          "location": "one.sf"
                        },
                        {
                          "class": "File",
                          "location": "two.sf"
                        }
                      ]
                    }
                  },
                  {
                    "ref": {
                      "input": "tx2gene"
                    },
                    "value": {
                      "class": "File",
                      "location": "map-alt.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "imported"
                  },
                  {
                    "ref": {
                      "input": "sample_column"
                    },
                    "value": "unit"
                  },
                  {
                    "ref": {
                      "input": "file_column"
                    },
                    "value": "path"
                  },
                  {
                    "ref": {
                      "input": "tx_column"
                    },
                    "value": "transcript"
                  },
                  {
                    "ref": {
                      "input": "gene_column"
                    },
                    "value": "feature"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-columns",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "samples"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tx2gene"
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
                            "input": "sample_column"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sample_column"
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
                            "input": "file_column"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "file_column"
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
                            "input": "tx_column"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "tx_column"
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
                            "input": "gene_column"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "gene_column"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-custom.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/map-alt.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/abundance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/length.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/samples.resolved.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/tximport.rds",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-controls-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-counts",
              "file-abundance",
              "file-lengths",
              "file-object",
              "file-samples",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-custom.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/map-alt.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-columns/outputs/imported/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-controls-01/observations.json"
            ]
          },
          {
            "key": "nested",
            "label": "Stage quantifications in separate sample directories",
            "doc": "The manifest names group_a/quant.sf and group_b/quant.sf. Supply both directories as companions of the sample File, preserving each basename and its own quant.sf. Read inputs.files in run.manifest.json to check the resolved paths. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "abundance"
              },
              {
                "input": "file_column"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "ignore_version"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "tx_column"
              },
              {
                "input": "type"
              }
            ],
            "common": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The manifest names group_a/quant.sf and group_b/quant.sf. Supply both directories as companions of the sample File, preserving each basename and its own quant.sf. Read inputs.files in run.manifest.json to check the resolved paths. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "quant-nested.tsv",
                      "secondaryFiles": [
                        {
                          "class": "Directory",
                          "location": "group_a"
                        },
                        {
                          "class": "Directory",
                          "location": "group_b"
                        }
                      ]
                    }
                  },
                  {
                    "ref": {
                      "input": "tx2gene"
                    },
                    "value": {
                      "class": "File",
                      "location": "mapping.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "imported"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-nested",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "samples"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tx2gene"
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
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-nested.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/abundance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/length.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/samples.resolved.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/tximport.rds",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-counts",
              "file-abundance",
              "file-lengths",
              "file-object",
              "file-samples",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-nested.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-nested/outputs/imported/versions.tsv"
            ]
          },
          {
            "key": "force",
            "label": "Refresh an import directory",
            "doc": "Supply a complete local input bundle and enable force to overwrite the helper's standard outputs. Check the current run.manifest.json before using files in this directory. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "force"
              },
              {
                "input": "abundance"
              },
              {
                "input": "file_column"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "ignore_version"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "tx_column"
              },
              {
                "input": "type"
              }
            ],
            "common": [
              {
                "input": "samples"
              },
              {
                "input": "tx2gene"
              },
              {
                "input": "outdir"
              },
              {
                "input": "force"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a complete local input bundle and enable force to overwrite the helper's standard outputs. Check the current run.manifest.json before using files in this directory. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "quant-list.tsv",
                      "secondaryFiles": [
                        {
                          "class": "File",
                          "location": "one.sf"
                        },
                        {
                          "class": "File",
                          "location": "two.sf"
                        }
                      ]
                    }
                  },
                  {
                    "ref": {
                      "input": "tx2gene"
                    },
                    "value": {
                      "class": "File",
                      "location": "mapping.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "imported"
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
                        "input": "samples"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tx2gene"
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
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/stderr.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/abundance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/counts.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/length.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/samples.resolved.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/tximport.rds",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-counts",
              "file-abundance",
              "file-lengths",
              "file-object",
              "file-samples",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-force/outputs/imported/versions.tsv"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Help or a missing required argument prints the helper syntax to stdout. In normal analysis the named files contain the results. Read capture.stdout for any native progress output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_tximport.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_common.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Library messages, warnings and failures are in stderr. A nonempty destination is rejected unless force was requested. Later errors may leave a directory or partial files. Check the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_tximport.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_common.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-help/stdout.txt"
            ]
          },
          {
            "key": "query-help",
            "label": "Read the rnaseq-tximport options",
            "doc": "Read the installed helper usage in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-help/stdout.txt"
            ]
          },
          {
            "key": "file-counts",
            "label": "Gene counts",
            "doc": "One row per summarized feature and one column per ordered sample. With countsFromAbundance no these are imported estimated counts, which can be nonintegral. With an incomplete mapping the two test totals were 40 and 71 across retained genes, compared with 100 and 100 for the full map. Both abundance-derived count methods used the retained totals. Check the mapping warning, method, counts and gene IDs. Read counts.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/versions.tsv"
            ],
            "output": "returned_counts"
          },
          {
            "key": "file-abundance",
            "label": "Gene abundance",
            "doc": "Sample columns hold the abundance reported by tximport for each summarized feature. With a partial mapping the two checked samples summed to 600000 and 700000 TPM. Read the gene rows actually retained before treating a column total as one million. Read abundance.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/versions.tsv"
            ],
            "output": "returned_abundance"
          },
          {
            "key": "file-lengths",
            "label": "Effective gene lengths",
            "doc": "Effective gene lengths summarized from transcript lengths and abundances for each sample. They can vary by sample. Read length.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/versions.tsv"
            ],
            "output": "returned_lengths"
          },
          {
            "key": "file-object",
            "label": "Serialized import result",
            "doc": "An RDS serialization of the native tximport list. Use readRDS in a trusted R environment to inspect its matrices and transformation settings. Read tximport.rds in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/versions.tsv"
            ],
            "output": "returned_object"
          },
          {
            "key": "file-samples",
            "label": "Sample manifest as read",
            "doc": "The helper writes the parsed input table, including its original relative path strings. The absolute paths actually passed to tximport appear in run.manifest.json under inputs.files. Read samples.resolved.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/versions.tsv"
            ],
            "output": "returned_samples"
          },
          {
            "key": "file-versions",
            "label": "Package versions",
            "doc": "Tab-separated component and version rows for this helper. Read versions.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/versions.tsv"
            ],
            "output": "returned_versions"
          },
          {
            "key": "file-manifest",
            "label": "Run parameters and file names",
            "doc": "The JSON records native arguments, UTC creation time, input paths, output basenames, parameters and runtime versions. Read it beside the actual files from the same completed run. Read run.manifest.json in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/versions.tsv"
            ],
            "output": "returned_manifest"
          },
          {
            "key": "file-session",
            "label": "R session information",
            "doc": "Text report of the R version, platform, locale and packages in this invocation. Read sessionInfo.txt in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/quant-list.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/mapping.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/one.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/two.sf",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/stderr.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/abundance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/counts.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/length.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/samples.resolved.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/tximport.rds",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/tximport-salmon/outputs/imported/versions.tsv"
            ],
            "output": "returned_session"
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
      "id": "#pca",
      "class": "CommandLineTool",
      "label": "Ordinate samples from an expression matrix",
      "doc": "Start with a numeric feature-by-sample matrix and an output directory. Add metadata to subset or group samples. Inspect top_variable_matrix.tsv for the actual selected features, pca_variance.tsv for PC percentages, and pca_scores.tsv for sample coordinates.",
      "baseCommand": [
        "taf-bioconductor-rnaseq",
        "rnaseq-pca"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the rnaseq-pca options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the helper's option names, types and documented defaults.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "matrix",
          "label": "Expression matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--matrix",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the numerical matrix for ordination of samples.\nValue: One TSV or CSV File with unique features in rows and numeric samples in columns.\nIf omitted: The helper prints usage and exits 2.\nConditions: The input requires at least two samples and two features before optional metadata selection. Stage sufficient samples and variable features for the requested transformation and scaling.\nExample: Use matrix.tsv containing five features and six samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrix"
          }
        },
        {
          "id": "metadata",
          "label": "Sample information",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--metadata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Attach named metadata columns to the samples.\nValue: One TSV or CSV File with a header, a unique sample ID per row, and the columns needed for this task.\nIf omitted: A model fit requires metadata. The standalone PCA helper can use just the matrix.\nConditions: Sample IDs must match matrix column names after parsing. An all-numeric ID column containing 001 and 002 can become 1 and 2 before matching. Use identifiers that survive parsing. Rename ordinary metadata columns PC1 and PC2 before running. They collide with calculated score columns during merging and can leave partial output when plotting fails.\nExample: Use samples.tsv containing sample, condition and batch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--metadata"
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
            "position": 3,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose a dedicated directory for this run.\nValue: A new or empty directory path. For the declared CWL ports use a non-hidden relative directory one or two levels below the job.\nIf omitted: The helper prints usage and exits 2 when this required path is missing.\nConditions: The helper creates directories before reading the data. Input errors can leave a directory, and later errors can leave partial files. Read the final status.\nExample: Use de, imported or pca for the respective example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          }
        },
        {
          "id": "gene_column",
          "label": "Matrix feature ID heading",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--gene-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the unique feature or gene identifiers in the matrix.\nValue: One case-sensitive column name.\nIf omitted: The helper looks for gene_id. When the selected name is absent, it uses column one.\nConditions: The other columns must be numeric with no missing values. A table reader may convert numeric-looking identifiers before they become text. The output matrix header uses the requested heading even when the input fell back to column one.\nExample: Use feature for custom-counts.tsv or labels.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene-column"
          }
        },
        {
          "id": "sample_column",
          "label": "Sample ID heading",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--sample-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the metadata column used to match matrix columns.\nValue: One existing, case-sensitive column containing unique sample identifiers.\nIf omitted: The native helper selects sample.\nConditions: Every metadata sample must have a matching matrix column. With metadata, the helper selects and reorders the matrix by these rows. Extra matrix samples are excluded.\nExample: Use unit for custom-samples.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample-column"
          }
        },
        {
          "id": "group_column",
          "label": "PCA point colour",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--group-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Map a column of the plotted score table to colour.\nValue: One column name available after joining optional metadata.\nIf omitted: The helper draws an uncoloured PCA plot.\nConditions: The built-in sample, PC1 and PC2 fields are available even without metadata. An absent colour column leaves the plot uncoloured. Inspect pca_scores.tsv and the PDF.\nExample: Use condition with samples.tsv or sample for the original sample IDs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--group-column"
          }
        },
        {
          "id": "top_var",
          "label": "Most variable features",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--top-var"
          },
          "doc": "Purpose: Select how many high-variance rows enter PCA.\nValue: A positive integer feature count for the illustrated analysis.\nIf omitted: The helper uses 500, capped at the number of input rows.\nConditions: Variance is calculated after optional log transformation and after matching metadata. top_variable_matrix.tsv lists the selected rows and values actually used before centering and scaling.\nExample: Use 3 to select the three most variable synthetic features.",
          "taffish:cli": {
            "origin": "local",
            "long": "--top-var"
          }
        },
        {
          "id": "log2",
          "label": "Apply log2(x + 1)",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--log2"
          },
          "doc": "Purpose: Transform expression values before choosing features and ordinating samples.\nValue: A switch with no value.\nIf omitted: The helper uses the supplied matrix values.\nConditions: Give values for which log2(x + 1) is finite. Already transformed inputs should be identified by the caller. This setting also changes top_variable_matrix.tsv.\nExample: Enable --log2 for the nonnegative example matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--log2"
          }
        },
        {
          "id": "scale",
          "label": "Scale features",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--scale"
          },
          "doc": "Purpose: Scale selected feature columns when applying prcomp to the transposed matrix.\nValue: A switch with no value.\nIf omitted: The helper centers features and leaves their scales unchanged.\nConditions: A constant selected feature cannot be scaled to unit variance. Check top_variable_matrix.tsv, pca_variance.tsv and the actual status before reading the plot.\nExample: Enable --scale with the three varying features.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scale"
          }
        },
        {
          "id": "force",
          "label": "Allow reuse of the output directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--force"
          },
          "doc": "Purpose: Write the helper's standard filenames in a populated destination.\nValue: A switch with no following value.\nIf omitted: The helper rejects a nonempty destination, including one containing a hidden file.\nConditions: Use a dedicated directory. Files with other names persist and recognizable old files can outlive a failed run. Inspect status and run.manifest.json.\nExample: Enable --force only for a deliberate refresh of your own output directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Help or a missing required argument prints the helper syntax to stdout. In normal analysis the named files contain the results. Read capture.stdout for any native progress output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "returned_scores",
          "label": "Sample coordinates",
          "doc": "One row per included sample with sample, PC1, PC2 and available metadata. PCA component signs can reverse without changing the geometry. Compare sample identities and distances.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/pca_scores.tsv",
              "*/*/pca_scores.tsv"
            ]
          }
        },
        {
          "id": "returned_variance",
          "label": "Variance by component",
          "doc": "Each row names one PC. Its percent_variance is 100 times that component variance divided by the sum of variances over all components of the selected sample-by-feature matrix after centering and any requested scaling. Read the full table to see this denominator. An all-constant two-sample matrix returned success with NA for the percentages and zero scores. Read the variance table before interpreting a plot.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/pca_variance.tsv",
              "*/*/pca_variance.tsv"
            ]
          }
        },
        {
          "id": "returned_features",
          "label": "Features selected for PCA",
          "doc": "The first column names selected rows. Sample columns contain the values after any requested log2 transformation and before prcomp centering or scaling.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/top_variable_matrix.tsv",
              "*/*/top_variable_matrix.tsv"
            ]
          }
        },
        {
          "id": "returned_plot",
          "label": "PCA scatter plot",
          "doc": "One 6 by 4 inch PDF showing sample positions. Axis labels include the percentage of variance, and an available colour field produces an appropriate colour mapping.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/pca_plot.pdf",
              "*/*/pca_plot.pdf"
            ]
          }
        },
        {
          "id": "returned_versions",
          "label": "Package versions",
          "doc": "Tab-separated component and version rows for this helper.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/versions.tsv",
              "*/*/versions.tsv"
            ]
          }
        },
        {
          "id": "returned_manifest",
          "label": "Run parameters and file names",
          "doc": "The JSON records native arguments, UTC creation time, input paths, output basenames, parameters and runtime versions. Read it beside the actual files from the same completed run.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*/run.manifest.json",
              "*/*/run.manifest.json"
            ]
          }
        },
        {
          "id": "returned_session",
          "label": "R session information",
          "doc": "Text report of the R version, platform, locale and packages in this invocation.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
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
          "doc": "Help or a missing required argument prints the helper syntax to stdout. In normal analysis the named files contain the results. Read capture.stdout for any native progress output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Library messages, warnings and failures are in stderr. A nonempty destination is rejected unless force was requested. Later errors may leave a directory or partial files. Check the exit status. An ordinary metadata column called PC1 conflicted with the computed coordinate. The helper wrote score data and a partial PDF before the plot failed, leaving no final manifest. Choose data column names distinct from PC1 and PC2."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The file ports collect the helper's exact known filenames at one or two non-hidden levels below the job directory. Other output paths require separate retrieval. A failed or forced run can leave preexisting or partial files. Stderr stays in the runner log."
        ],
        "basis": "All options declared by this release's installed helper and its optparse help are represented. Content validation, data-dependent model behavior, input file associations and native library warnings also require inspecting the supplied resources and output."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_pca.R"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Fixed ARM64 checks with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json"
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
                "input": "matrix"
              },
              {
                "input": "metadata"
              },
              {
                "input": "outdir"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "group_column"
              },
              {
                "input": "top_var"
              },
              {
                "input": "log2"
              },
              {
                "input": "scale"
              },
              {
                "input": "force"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the rnaseq-pca options",
            "doc": "Print the helper's option names, types and documented defaults. Read the installed helper usage in capture.stdout.",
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
                "doc": "Print the helper's option names, types and documented defaults. Read the installed helper usage in capture.stdout.",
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
                          "input": "matrix"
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
                          "input": "outdir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "gene_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "sample_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "group_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "top_var"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "log2"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "scale"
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-help",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-help/stdout.txt"
            ]
          },
          {
            "key": "matrix",
            "label": "Inspect sample variation in a matrix",
            "doc": "Supply a numeric expression matrix and a fresh output directory. The example compares six samples. PC1 accounts for 98.35 percent of variance and PC2 for 1.42 percent in this artificial matrix. Read sample coordinates in pca_scores.tsv and PC percentages in pca_variance.tsv. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "log2"
              },
              {
                "input": "scale"
              },
              {
                "input": "top_var"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a numeric expression matrix and a fresh output directory. The example compares six samples. PC1 accounts for 98.35 percent of variance and PC2 for 1.42 percent in this artificial matrix. Read sample coordinates in pca_scores.tsv and PC percentages in pca_variance.tsv. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "pca"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-matrix",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix"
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
                          "input": "sample_column"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "group_column"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_scores.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_variance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/top_variable_matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-scores",
              "file-variance",
              "file-features",
              "file-plot",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/versions.tsv"
            ]
          },
          {
            "key": "group",
            "label": "Colour samples using metadata",
            "doc": "Match the metadata IDs to matrix columns and select condition for colouring. Read the joined sample groups in pca_scores.tsv and inspect points in pca_plot.pdf. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "group_column"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "log2"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "scale"
              },
              {
                "input": "top_var"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "group_column"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Match the metadata IDs to matrix columns and select condition for colouring. Read the joined sample groups in pca_scores.tsv and inspect points in pca_plot.pdf. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "pca"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "group_column"
                    },
                    "value": "condition"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-group",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix"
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
                            "input": "group_column"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "group_column"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/pca_scores.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/pca_variance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/top_variable_matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/independent/native-own-02/review-pca-score-conflict/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-scores",
              "file-variance",
              "file-features",
              "file-plot",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group/outputs/pca/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/independent/native-own-02/review-pca-score-conflict/stderr.txt"
            ]
          },
          {
            "key": "transform",
            "label": "Ordinate log-transformed, scaled features",
            "doc": "For this nonnegative toy matrix, enable log2, select three variable features and request scaling. Inspect the three rows in top_variable_matrix.tsv and the percent_variance column. The top-var setting is optional when all selected rows can be scaled. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "top_var"
              },
              {
                "input": "log2"
              },
              {
                "input": "scale"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "group_column"
              },
              {
                "input": "metadata"
              },
              {
                "input": "sample_column"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "top_var"
              },
              {
                "input": "log2"
              },
              {
                "input": "scale"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For this nonnegative toy matrix, enable log2, select three variable features and request scaling. Inspect the three rows in top_variable_matrix.tsv and the percent_variance column. The top-var setting is optional when all selected rows can be scaled. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "pca"
                  },
                  {
                    "ref": {
                      "input": "top_var"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "log2"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "scale"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-transform",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix"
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
                            "input": "log2"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "log2"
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
                            "input": "scale"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scale"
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
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/pca_scores.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/pca_variance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/top_variable_matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-controls-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-scores",
              "file-variance",
              "file-features",
              "file-plot",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-transform/outputs/pca/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-controls-01/observations.json"
            ]
          },
          {
            "key": "subset",
            "label": "Ordinate a subset of samples",
            "doc": "Supply a four-row sample table against the six-column matrix. Read the sample IDs of the returned scores and the order of the selected matrix columns. The helper uses the samples named in the table. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "group_column"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "log2"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "scale"
              },
              {
                "input": "top_var"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "group_column"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a four-row sample table against the six-column matrix. Read the sample IDs of the returned scores and the order of the selected matrix columns. The helper uses the samples named in the table. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "pca"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "subset.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "group_column"
                    },
                    "value": "condition"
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
                        "input": "matrix"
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
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/subset.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/pca_scores.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/pca_variance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/top_variable_matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-scores",
              "file-variance",
              "file-features",
              "file-plot",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/subset.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-subset/outputs/pca/versions.tsv"
            ]
          },
          {
            "key": "columns",
            "label": "Use custom feature and sample ID headings",
            "doc": "Select feature in labels.tsv and unit in the metadata. Choose batch for colouring. The sample key in the score table is called sample. Confirm the selected identifiers and group labels in that output. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "group_column"
              },
              {
                "input": "force"
              },
              {
                "input": "log2"
              },
              {
                "input": "scale"
              },
              {
                "input": "top_var"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "metadata"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "group_column"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select feature in labels.tsv and unit in the metadata. Choose batch for colouring. The sample key in the score table is called sample. Confirm the selected identifiers and group labels in that output. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "labels.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "pca"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom-samples.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "sample_column"
                    },
                    "value": "unit"
                  },
                  {
                    "ref": {
                      "input": "gene_column"
                    },
                    "value": "feature"
                  },
                  {
                    "ref": {
                      "input": "group_column"
                    },
                    "value": "batch"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-columns",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix"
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
                            "input": "gene_column"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "gene_column"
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
                            "input": "sample_column"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sample_column"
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/labels.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom-samples.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/pca_scores.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/pca_variance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/top_variable_matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/versions.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-controls-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-scores",
              "file-variance",
              "file-features",
              "file-plot",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/labels.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/custom-samples.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-columns/outputs/pca/versions.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-controls-01/observations.json"
            ]
          },
          {
            "key": "group-without-table",
            "label": "Colour points by their sample IDs",
            "doc": "Use the built-in sample field from the scores. No metadata table is required. The resulting colour groups name samples even without additional annotations. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "group_column"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "log2"
              },
              {
                "input": "scale"
              },
              {
                "input": "top_var"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "group_column"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the built-in sample field from the scores. No metadata table is required. The resulting colour groups name samples even without additional annotations. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "pca"
                  },
                  {
                    "ref": {
                      "input": "group_column"
                    },
                    "value": "sample"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-group-without-table",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix"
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
                            "input": "group_column"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "group_column"
                          },
                          "value": "sample"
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
                          "input": "metadata"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "sample_column"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/pca_scores.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/pca_variance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/top_variable_matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-scores",
              "file-variance",
              "file-features",
              "file-plot",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-group-without-table/outputs/pca/versions.tsv"
            ]
          },
          {
            "key": "one-var",
            "label": "Inspect a single selected feature",
            "doc": "Select one top feature of a matrix that initially has at least two features and samples. In this test pca_variance.tsv lists only PC1 at 100 percent. The helper fills the PC2 score with zero and renders its axis as zero percent. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "top_var"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "group_column"
              },
              {
                "input": "log2"
              },
              {
                "input": "metadata"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "scale"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "top_var"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select one top feature of a matrix that initially has at least two features and samples. In this test pca_variance.tsv lists only PC1 at 100 percent. The helper fills the PC2 score with zero and renders its axis as zero percent. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "pca"
                  },
                  {
                    "ref": {
                      "input": "top_var"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-one-var",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix"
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
                            "input": "top_var"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "top_var"
                          },
                          "value": 1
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
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/pca_scores.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/pca_variance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/top_variable_matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-scores",
              "file-variance",
              "file-features",
              "file-plot",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-one-var/outputs/pca/versions.tsv"
            ]
          },
          {
            "key": "force",
            "label": "Refresh PCA results in an existing directory",
            "doc": "Use a directory reserved for this analysis. Enable force to allow overwriting the standard outputs. A preexisting unrelated hidden file remains in the test. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "force"
              },
              {
                "input": "gene_column"
              },
              {
                "input": "group_column"
              },
              {
                "input": "log2"
              },
              {
                "input": "metadata"
              },
              {
                "input": "sample_column"
              },
              {
                "input": "scale"
              },
              {
                "input": "top_var"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "force"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a directory reserved for this analysis. Enable force to allow overwriting the standard outputs. A preexisting unrelated hidden file remains in the test. Choose a new job-relative output directory unless deliberately reusing it. Read the named results and three supporting records after successful completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "pca"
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
                        "input": "matrix"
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
                    }
                  ]
                },
                "doc": "Supply the required inputs for this task and leave competing query and input modes unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/stdout.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/pca_scores.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/pca_variance.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/run.manifest.json",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/sessionInfo.txt",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/top_variable_matrix.tsv",
                  "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/versions.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "file-scores",
              "file-variance",
              "file-features",
              "file-plot",
              "file-versions",
              "file-manifest",
              "file-session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-force/outputs/pca/versions.tsv"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Help or a missing required argument prints the helper syntax to stdout. In normal analysis the named files contain the results. Read capture.stdout for any native progress output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_pca.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_common.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-help/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Library messages, warnings and failures are in stderr. A nonempty destination is rejected unless force was requested. Later errors may leave a directory or partial files. Check the exit status. An ordinary metadata column called PC1 conflicted with the computed coordinate. The helper wrote score data and a partial PDF before the plot failed, leaving no final manifest. Choose data column names distinct from PC1 and PC2.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_pca.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/installed/R/rnaseq_common.R",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-help/stdout.txt"
            ]
          },
          {
            "key": "query-help",
            "label": "Read the rnaseq-pca options",
            "doc": "Read the installed helper usage in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-help/stdout.txt"
            ]
          },
          {
            "key": "file-scores",
            "label": "Sample coordinates",
            "doc": "One row per included sample with sample, PC1, PC2 and available metadata. PCA component signs can reverse without changing the geometry. Compare sample identities and distances. Read pca_scores.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/versions.tsv"
            ],
            "output": "returned_scores"
          },
          {
            "key": "file-variance",
            "label": "Variance by component",
            "doc": "Each row names one PC. Its percent_variance is 100 times that component variance divided by the sum of variances over all components of the selected sample-by-feature matrix after centering and any requested scaling. Read the full table to see this denominator. An all-constant two-sample matrix returned success with NA for the percentages and zero scores. Read the variance table before interpreting a plot. Read pca_variance.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/versions.tsv"
            ],
            "output": "returned_variance"
          },
          {
            "key": "file-features",
            "label": "Features selected for PCA",
            "doc": "The first column names selected rows. Sample columns contain the values after any requested log2 transformation and before prcomp centering or scaling. Read top_variable_matrix.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/versions.tsv"
            ],
            "output": "returned_features"
          },
          {
            "key": "file-plot",
            "label": "PCA scatter plot",
            "doc": "One 6 by 4 inch PDF showing sample positions. Axis labels include the percentage of variance, and an available colour field produces an appropriate colour mapping. Read pca_plot.pdf in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/versions.tsv"
            ],
            "output": "returned_plot"
          },
          {
            "key": "file-versions",
            "label": "Package versions",
            "doc": "Tab-separated component and version rows for this helper. Read versions.tsv in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/versions.tsv"
            ],
            "output": "returned_versions"
          },
          {
            "key": "file-manifest",
            "label": "Run parameters and file names",
            "doc": "The JSON records native arguments, UTC creation time, input paths, output basenames, parameters and runtime versions. Read it beside the actual files from the same completed run. Read run.manifest.json in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/versions.tsv"
            ],
            "output": "returned_manifest"
          },
          {
            "key": "file-session",
            "label": "R session information",
            "doc": "Text report of the R version, platform, locale and packages in this invocation. Read sessionInfo.txt in the requested output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/stdout.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/fixtures/inputs/matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_scores.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/pca_variance.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/run.manifest.json",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/sessionInfo.txt",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/top_variable_matrix.tsv",
              "../../../../../../logs/bio/tools/bioconductor-rnaseq/3.23-r1/rev-1/native-01/pca-matrix/outputs/pca/versions.tsv"
            ],
            "output": "returned_session"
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
