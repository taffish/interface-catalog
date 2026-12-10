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
  "taffish:entryBasis": "The tagged biser 1.4-r2 release supplies the BISER launcher and biser executable. This descriptor contains 2 processes. Each process records its parameter, usage and result coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/biser",
    "name": "biser",
    "version": "1.4-r2",
    "command": "taf-biser"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "TAFFISH BISER launcher",
      "doc": "Read package help or packaging identity here. Select #biser for the native BISER command. In command mode a bare first filename is treated as an executable name, even after the delimiter. Spell taf-biser biser before positional genomes. The option-leading default can also be reached with -- before upstream flags. This packaging requests linux/amd64 for Docker and Podman. An ARM host needs working amd64 emulation.",
      "baseCommand": [
        "taf-biser"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read package help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Show the packaged command list.\nValue: A switch taking no argument.\nIf omitted: The command does not request this report.\nConditions: Use the switch alone for this query.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read packaging identity",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print packaging version 1.4-r2 and its repository.\nValue: A switch taking no argument.\nIf omitted: The command does not request this report.\nConditions: Use the switch alone for this query.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        },
        {
          "id": "compile",
          "label": "Inspect the default runner",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--compile"
          },
          "doc": "Purpose: Print generated shell for the default BISER command.\nValue: A switch taking no argument.\nIf omitted: The command does not request this report.\nConditions: Use the switch alone for this query.\nExample: Enable --compile.",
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
          "doc": "Read the selected result or query from capture.stdout.",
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
          "doc": "Read the selected result or query from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr and the process exit code."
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
          "evidence": "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Offline tagged launcher/compile checks."
          ],
          "evidence": "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/result.json"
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
            "label": "Read package help",
            "doc": "Show the packaged command list. Read the fixed release's usage text in capture.stdout.",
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
                "doc": "Show the packaged command list. Read the fixed release's usage text in capture.stdout.",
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
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/wrapper-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/wrapper-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read packaging identity",
            "doc": "Print packaging version 1.4-r2 and its repository. Read the wrapper identity in capture.stdout.",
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
                "doc": "Print packaging version 1.4-r2 and its repository. Read the wrapper identity in capture.stdout.",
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
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/wrapper-version/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "query-version"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/wrapper-version/stdout.txt"
            ]
          },
          {
            "key": "compile",
            "label": "Inspect the default runner",
            "doc": "Print generated shell for the default BISER command. Read the generated runner in capture.stdout. No BISER analysis runs.",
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
                "doc": "Print generated shell for the default BISER command. Read the generated runner in capture.stdout. No BISER analysis runs.",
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
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/compile-default/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "query-compile"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/compile-default/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the selected result or query from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/result.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr and the process exit code.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/result.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Read package help",
            "doc": "Read the fixed release's usage text in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/wrapper-help/stdout.txt"
            ]
          },
          {
            "key": "query-version",
            "label": "Read packaging identity",
            "doc": "Read the wrapper identity in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/wrapper-version/stdout.txt"
            ]
          },
          {
            "key": "query-compile",
            "label": "Inspect the default runner",
            "doc": "Read the generated runner in capture.stdout. No BISER analysis runs.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/launcher-01/compile-default/stdout.txt"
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
      "id": "#biser",
      "class": "CommandLineTool",
      "label": "Detect and decompose segmental duplications",
      "doc": "Use one FASTA or compare distinct named assemblies. Choose masking, retained intermediates and decomposition according to your input and intended output. Cross-genome detection searches chromosomes in the lexically earlier stem against duplication intervals found within the later stem. An empty result can occur even if assemblies share sequence. The Python driver keys assemblies by Path.stem. Repeated stems discard earlier paths. A successful run on one retained genome therefore cannot prove that a requested pair of inputs was compared.",
      "baseCommand": [
        "taf-biser",
        "biser"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read BISER help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: List the native search options.\nValue: A switch taking no argument.\nIf omitted: The command does not request this report.\nConditions: Use the switch alone for this query.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the BISER version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Show the upstream program version.\nValue: A switch taking no argument.\nIf omitted: The command does not request this report.\nConditions: Use the switch alone for this query.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        },
        {
          "id": "test",
          "label": "Native executable self-test",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "test"
          },
          "doc": "Purpose: Ask the packaged Python entry to check the native BISER hello response.\nValue: A switch taking no argument.\nIf omitted: No compatibility query is selected.\nConditions: Use this command token alone, before any normal options. A successful test prints no business result.\nExample: Enable test."
        },
        {
          "id": "output",
          "label": "Duplication pair filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the main paired-interval result exactly as it should be written.\nValue: One writable output filename in the job directory.\nIf omitted: The normal parser requires this argument.\nConditions: Use a new path with an existing writable parent. An old output can be overwritten. A .bed suffix is convenient for the CWL file port.\nExample: Use pairs.bed in the associated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "threads",
          "label": "Worker processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--threads"
          },
          "doc": "Purpose: Control the number of parallel search and alignment workers.\nValue: A positive worker count.\nIf omitted: The Python driver starts with one worker.\nConditions: The native child sets OMP_NUM_THREADS=1. Available CPU and memory constrain a useful worker count.\nExample: Use 1 in the associated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "temp",
          "label": "New scratch parent",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--temp",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create a fresh biser.* work directory under this parent.\nValue: A job-local directory path; the release creates the parent if necessary.\nIf omitted: The system temporary directory supplies the parent.\nConditions: With --resume the selected existing run takes precedence. A kept directory can occupy substantial space.\nExample: Use scratch in the associated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--temp",
            "short": "-T"
          }
        },
        {
          "id": "hard",
          "label": "Already hard-masked assemblies",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--hard"
          },
          "doc": "Purpose: Skip creation and indexing of masked copies and use the input assemblies directly.\nValue: A switch taking no argument.\nIf omitted: The native driver hard-masks copies and indexes them with Samtools.\nConditions: Stage the existing adjacent .fai for every hard-masked FASTA. If there are no clusters, hard mode with decomposition can fail after creating an empty pair file.\nExample: Enable --hard.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hard",
            "short": "-H"
          }
        },
        {
          "id": "keep_contigs",
          "label": "Keep custom sequence names",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--keep-contigs"
          },
          "doc": "Purpose: Include sequences whose names contain an underscore and the exact name chrM.\nValue: A switch taking no argument.\nIf omitted: The driver removes those names from the search schedule.\nConditions: Other scaffold names can pass even without this option. Check contig names in the FASTA index.\nExample: Enable --keep-contigs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-contigs"
          }
        },
        {
          "id": "keep_temp",
          "label": "Retain intermediate files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--keep-temp"
          },
          "doc": "Purpose: Keep the newly created run directory and print its path.\nValue: A switch taking no argument.\nIf omitted: After a successful fresh run the driver removes its scratch directory.\nConditions: Retain the complete directory and the input paths, bytes and options together for a later resume.\nExample: Enable --keep-temp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-temp",
            "short": "-k"
          }
        },
        {
          "id": "resume",
          "label": "Retained BISER run directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--resume",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Continue a former run using native status markers and intermediate files.\nValue: The actual biser.* run directory containing status and intermediate subdirectories, not its parent.\nIf omitted: A new run directory is created.\nConditions: Use a private writable run directory and identical input locations and bytes. Cache markers omit content hashes. An old output with its translation marked complete can be missing after a successful resume. Choose a fresh output name when recovering a moved file and verify the actual interval file. CWL staging can change paths or access.\nExample: Use retained-run in the associated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--resume"
          }
        },
        {
          "id": "skip",
          "label": "Skip element decomposition",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--no-decomposition"
          },
          "doc": "Purpose: Stop after collecting pairwise alignments.\nValue: A switch taking no argument.\nIf omitted: The driver attempts clustering and element decomposition.\nConditions: The pair file still exists on success; the .elem.txt table is not requested. Prefer clean filenames to avoid mistaking an older sidecar for a new result.\nExample: Enable --no-decomposition.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-decomposition"
          }
        },
        {
          "id": "error",
          "label": "Maximum duplication error",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--max-error"
          },
          "doc": "Purpose: Set the total maximum error passed to the search stage.\nValue: Percentage strictly greater than 0 and strictly less than 100. The driver divides by 100 for the executable.\nIf omitted: The native default is 30 percent.\nConditions: Both 0 and 100 are rejected during argument parsing.\nExample: Use 25 in the associated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-error"
          }
        },
        {
          "id": "edit_error",
          "label": "Maximum edit error excluding large gaps",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--max-edit-error"
          },
          "doc": "Purpose: Set the second, gap-excluding search error limit.\nValue: Percentage strictly between 0 and 100.\nIf omitted: The native default is 15 percent.\nConditions: Enter 12.5 for 12.5 percent; the driver converts to a fraction internally.\nExample: Use 12.5 in the associated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-edit-error"
          }
        },
        {
          "id": "chunk",
          "label": "Search chunk span",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--max-chromosome-size"
          },
          "doc": "Purpose: Partition each selected reference sequence into search starting offsets separated by this many bases.\nValue: A positive integer in bases for a meaningful sequence sweep.\nIf omitted: The native default is 300000000 bases.\nConditions: Zero raises a range-step error. A nonpositive value is inappropriate for a forward sweep.\nExample: Use 12000 in the associated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-chromosome-size"
          }
        },
        {
          "id": "kmer",
          "label": "Search k-mer size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--kmer-size"
          },
          "doc": "Purpose: Set the seed length passed to the compiled search executable.\nValue: An integer length in bases. The packaged test uses 14.\nIf omitted: The native default is 14.\nConditions: Other settings can change discovery and performance; no exhaustive native range was established.\nExample: Use 14 in the associated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmer-size"
          }
        },
        {
          "id": "winnow",
          "label": "Winnowing window",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--winnow-size"
          },
          "doc": "Purpose: Set the window argument used by the native search minimizer step.\nValue: An integer window setting; 16 was exercised in this release.\nIf omitted: The native default is 16.\nConditions: Interpret results with the selected k-mer and error settings; other combinations were not exhaustively tested.\nExample: Use 16 in the associated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--winnow-size"
          }
        },
        {
          "id": "ld",
          "label": "Native library search path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--ld-path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override LD_LIBRARY_PATH for the compiled BISER subprocess.\nValue: A Linux library directory or colon-separated list inside this fixed image.\nIf omitted: The driver supplies no explicit library-path override.\nConditions: Debug mode requires the matching packaged shared libraries. Host library paths generally do not exist inside the container.\nExample: Use /opt/biser/lib/python3.11/site-packages/biser/exe in the associated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ld-path"
          }
        },
        {
          "id": "heap",
          "label": "Initial native GC heap setting",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--gc-heap",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set GC_INITIAL_HEAP_SIZE in the compiled program's environment.\nValue: A collector size string. The bounded test used 16M.\nIf omitted: No explicit initial heap setting is supplied.\nConditions: This is an initial setting, not a container memory limit.\nExample: Use 16M in the associated task.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gc-heap"
          }
        },
        {
          "id": "genomes",
          "label": "Genome assemblies in command order",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 70,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Select one assembly for within-genome detection, or multiple assemblies for within- and cross-genome comparisons.\nValue: An ordered list of local FASTA files. Supply the matching adjacent .fai files for portable use.\nIf omitted: The normal analysis requires at least one genome.\nConditions: Each assembly is keyed by its filename after removing only the final suffix. Distinct paths sharing that stem collapse to the last one. For distinct stems the lexically earlier genome is searched against internal duplication intervals detected in the later genome. Filename assignment can change cross-genome rows.\nExample: Use first.fa in the associated task.",
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            },
            {
              "pattern": ".gzi",
              "required": false
            }
          ]
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The driver writes stage messages, timing, temporary locations and caught runtime errors to stdout. Parse the named interval file for duplication calls.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "returned_pairs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Pair intervals",
          "doc": "Conventional .bed filenames are returned. A suffixless output keeps its exact native name and requires separate retention.",
          "outputBinding": {
            "glob": [
              "*.bed",
              "*/*.bed"
            ]
          }
        },
        {
          "id": "returned_elements",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Element intervals",
          "doc": "Element files can be absent when decomposition is skipped or finds no clusters.",
          "outputBinding": {
            "glob": [
              "*.elem.txt",
              "*/*.elem.txt"
            ]
          }
        },
        {
          "id": "retained_runs",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Retained scratch directories",
          "doc": "Visible biser.* scratch roots under the job or one child. A normal ephemeral scratch directory is not a returned result.",
          "outputBinding": {
            "glob": [
              "biser.*/",
              "*/biser.*/"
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
          "doc": "The driver writes stage messages, timing, temporary locations and caught runtime errors to stdout. Parse the named interval file for duplication calls."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The argument parser and progress display write to stderr. A caught native runtime error can appear in stdout and a named file may already exist."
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
          "evidence": "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "date": "2026-11-22",
          "result": "pass",
          "scope": [
            "Bounded local Linux amd64 execution with the fixed package; see the specific task evidence."
          ],
          "evidence": "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/result.json"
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
                "input": "test"
              },
              {
                "input": "output"
              },
              {
                "input": "threads"
              },
              {
                "input": "temp"
              },
              {
                "input": "hard"
              },
              {
                "input": "keep_contigs"
              },
              {
                "input": "keep_temp"
              },
              {
                "input": "resume"
              },
              {
                "input": "skip"
              },
              {
                "input": "error"
              },
              {
                "input": "edit_error"
              },
              {
                "input": "chunk"
              },
              {
                "input": "kmer"
              },
              {
                "input": "winnow"
              },
              {
                "input": "ld"
              },
              {
                "input": "heap"
              },
              {
                "input": "genomes"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "range-error",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "error"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "error"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "Both endpoints are excluded by the release parser.",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/site-packages/biser/__main__.py",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/error-min/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/error-min/stderr.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/percent-upper/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/percent-upper/stderr.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "error"
              }
            }
          },
          {
            "key": "range-edit_error",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "edit_error"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "edit_error"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "Both endpoints are excluded by the release parser.",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/site-packages/biser/__main__.py",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/edit-lower/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/edit-lower/stderr.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/edit-max/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/edit-max/stderr.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "edit_error"
              }
            }
          },
          {
            "key": "positive-workers",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "A worker pool requires at least one process.",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/site-packages/biser/__main__.py",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/threads-zero/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/threads-zero/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/stderr.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "nonzero-chunk",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "chunk"
              },
              "value": 0
            },
            "doc": "A zero chromosome span fails at the native range step. Use a positive size for a forward search.",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/site-packages/biser/__main__.py",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/chunk-zero/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/chunk-zero/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/stderr.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "chunk"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read BISER help",
            "doc": "List the native search options. Read the BISER 1.4 option and positional-argument table in capture.stdout.",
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
                "doc": "List the native search options. Read the BISER 1.4 option and positional-argument table in capture.stdout.",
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
                          "input": "test"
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
                          "input": "threads"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "temp"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hard"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "keep_contigs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "keep_temp"
                        }
                      }
                    },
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "skip"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "error"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "edit_error"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "chunk"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "kmer"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "winnow"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "ld"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "heap"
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
                              "input": "genomes"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-help/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-help/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read the BISER version",
            "doc": "Show the upstream program version. Read biser v1.4 in capture.stdout.",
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
                "doc": "Show the upstream program version. Read biser v1.4 in capture.stdout.",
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
                          "input": "test"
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
                          "input": "threads"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "temp"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hard"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "keep_contigs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "keep_temp"
                        }
                      }
                    },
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "skip"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "error"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "edit_error"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "chunk"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "kmer"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "winnow"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "ld"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "heap"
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
                              "input": "genomes"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-version/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-version/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "query-version"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-version/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-version/stdout.txt"
            ]
          },
          {
            "key": "self-test",
            "label": "Check the installed native executable",
            "doc": "Send the literal test token; the native hello response is checked internally. Success is silent. This check takes no genome and creates no pair file.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "test"
              }
            ],
            "common": [
              {
                "input": "test"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Send the literal test token; the native hello response is checked internally. Success is silent. This check takes no genome and creates no pair file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "test"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-self-test",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "test"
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
                          "input": "threads"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "temp"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hard"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "keep_contigs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "keep_temp"
                        }
                      }
                    },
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "skip"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "error"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "edit_error"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "chunk"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "kmer"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "winnow"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "ld"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "heap"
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
                              "input": "genomes"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/native-test/command.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "self-test"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/native-test/command.json"
            ]
          },
          {
            "key": "single",
            "label": "Detect duplications within one assembly",
            "doc": "Use one assembly with a unique filename stem and a separate output filename. The default branch hard-masks a working copy. Read the two interval spans in each pair row and the element table only if decomposition produced it.",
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
                "input": "genomes"
              },
              {
                "input": "threads"
              },
              {
                "input": "temp"
              },
              {
                "input": "keep_contigs"
              },
              {
                "input": "keep_temp"
              },
              {
                "input": "skip"
              },
              {
                "input": "error"
              },
              {
                "input": "edit_error"
              },
              {
                "input": "chunk"
              },
              {
                "input": "kmer"
              },
              {
                "input": "winnow"
              },
              {
                "input": "ld"
              },
              {
                "input": "heap"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "genomes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one assembly with a unique filename stem and a separate output filename. The default branch hard-masks a working copy. Read the two interval spans in each pair row and the element table only if decomposition produced it.",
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
                    "value": "pairs.bed"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "first.fa"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "unusual-name",
                "doc": "The output is the exact filename catalog-pairs, with no automatic .bed suffix. Retain that file separately from suffix-based CWL outputs.",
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
                    "value": "catalog-pairs"
                  },
                  {
                    "ref": {
                      "input": "skip"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "first.fa"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "search-settings",
                "doc": "Use one worker, two percentage limits and the stated search-window settings. An artificial repeat gives one observed pair; these example settings are not tuning recommendations.",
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
                    "value": "pairs.bed"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "error"
                    },
                    "value": 25
                  },
                  {
                    "ref": {
                      "input": "edit_error"
                    },
                    "value": 12.5
                  },
                  {
                    "ref": {
                      "input": "chunk"
                    },
                    "value": 12000
                  },
                  {
                    "ref": {
                      "input": "kmer"
                    },
                    "value": 14
                  },
                  {
                    "ref": {
                      "input": "winnow"
                    },
                    "value": 16
                  },
                  {
                    "ref": {
                      "input": "heap"
                    },
                    "value": "16M"
                  },
                  {
                    "ref": {
                      "input": "skip"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "first.fa"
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "genomes"
                      },
                      "min": 1,
                      "max": 1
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
                          "input": "test"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hard"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "resume"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/stdout.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/stderr.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/stdout.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/stderr.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/stdout.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "pairs",
              "elements"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/stderr.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/stderr.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/tunable/stderr.txt"
            ]
          },
          {
            "key": "multiple",
            "label": "Compare duplications across assemblies",
            "doc": "Give at least two FASTAs with distinct stems. BISER detects internal duplication intervals in each genome. For a pair of stems in lexical order it searches chromosomes of the earlier genome against the intervals already found in the later genome. Two identical single-copy inputs can yield zero cross-genome rows. Renaming inputs can change the direction and the calls. Distinguish within-genome and cross-genome rows using the assembly-pair column. This example skips decomposition.",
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
                "input": "threads"
              },
              {
                "input": "skip"
              },
              {
                "input": "genomes"
              },
              {
                "input": "temp"
              },
              {
                "input": "hard"
              },
              {
                "input": "keep_contigs"
              },
              {
                "input": "keep_temp"
              },
              {
                "input": "error"
              },
              {
                "input": "edit_error"
              },
              {
                "input": "chunk"
              },
              {
                "input": "kmer"
              },
              {
                "input": "winnow"
              },
              {
                "input": "ld"
              },
              {
                "input": "heap"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "genomes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give at least two FASTAs with distinct stems. BISER detects internal duplication intervals in each genome. For a pair of stems in lexical order it searches chromosomes of the earlier genome against the intervals already found in the later genome. Two identical single-copy inputs can yield zero cross-genome rows. Renaming inputs can change the direction and the calls. Distinguish within-genome and cross-genome rows using the assembly-pair column. This example skips decomposition.",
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
                    "value": "pairs.bed"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "skip"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "first.fa"
                      },
                      {
                        "class": "File",
                        "location": "second.fa"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-multiple",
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "genomes"
                      },
                      "min": 2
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
                          "input": "test"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "resume"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/several/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/several/stdout.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/several/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "pairs",
              "elements"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/several/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/several/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/several/stderr.txt"
            ]
          },
          {
            "key": "hard",
            "label": "Use already hard-masked input",
            "doc": "Select --hard and keep the matching .fai beside every FASTA. The checked fixture has a repeat and produces one pair and an element table. With no clusters, the copy of the missing element table can fail after an empty pair file has already been written.",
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
                "input": "hard"
              },
              {
                "input": "genomes"
              },
              {
                "input": "threads"
              },
              {
                "input": "temp"
              },
              {
                "input": "keep_contigs"
              },
              {
                "input": "keep_temp"
              },
              {
                "input": "skip"
              },
              {
                "input": "error"
              },
              {
                "input": "edit_error"
              },
              {
                "input": "chunk"
              },
              {
                "input": "kmer"
              },
              {
                "input": "winnow"
              },
              {
                "input": "ld"
              },
              {
                "input": "heap"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "hard"
              },
              {
                "input": "genomes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select --hard and keep the matching .fai beside every FASTA. The checked fixture has a repeat and produces one pair and an element table. With no clusters, the copy of the missing element table can fail after an empty pair file has already been written.",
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
                    "value": "pairs.bed"
                  },
                  {
                    "ref": {
                      "input": "hard"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "first.fa"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "no-elements",
                "doc": "Use --no-decomposition for an already hard-masked, indexed no-hit fixture. An empty pair file and exit zero were observed.",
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
                    "value": "pairs.bed"
                  },
                  {
                    "ref": {
                      "input": "hard"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.fa"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "installed-libraries",
                "doc": "Debug the packaged native library search path with the existing library directory and an explicit 16M initial heap. This example is specific to the fixed amd64 release.",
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
                    "value": "pairs.bed"
                  },
                  {
                    "ref": {
                      "input": "hard"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ld"
                    },
                    "value": "/opt/biser/lib/python3.11/site-packages/biser/exe"
                  },
                  {
                    "ref": {
                      "input": "heap"
                    },
                    "value": "16M"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "first.fa"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hard",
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
                      "op": "eq",
                      "ref": {
                        "input": "hard"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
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
                          "input": "test"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "resume"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard/stdout.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard/stderr.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard-tiny-no-elements/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard-tiny-no-elements/stdout.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard-tiny-no-elements/stderr.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/ld-debug/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/ld-debug/stdout.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/ld-debug/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "pairs",
              "elements"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard/stderr.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard-tiny-no-elements/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard-tiny-no-elements/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/hard-tiny-no-elements/stderr.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/ld-debug/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/ld-debug/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/extra-native-01/ld-debug/stderr.txt"
            ]
          },
          {
            "key": "scaffolds",
            "label": "Include custom sequence names",
            "doc": "Select this for sequence names containing an underscore or the exact name chrM. Compare the names against the .fai. With unit_A, omitting this switch skipped the entire reference and a pair-only run still exited successfully.",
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
                "input": "keep_contigs"
              },
              {
                "input": "genomes"
              },
              {
                "input": "threads"
              },
              {
                "input": "temp"
              },
              {
                "input": "hard"
              },
              {
                "input": "keep_temp"
              },
              {
                "input": "skip"
              },
              {
                "input": "error"
              },
              {
                "input": "edit_error"
              },
              {
                "input": "chunk"
              },
              {
                "input": "kmer"
              },
              {
                "input": "winnow"
              },
              {
                "input": "ld"
              },
              {
                "input": "heap"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "keep_contigs"
              },
              {
                "input": "genomes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select this for sequence names containing an underscore or the exact name chrM. Compare the names against the .fai. With unit_A, omitting this switch skipped the entire reference and a pair-only run still exited successfully.",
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
                    "value": "pairs.bed"
                  },
                  {
                    "ref": {
                      "input": "keep_contigs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "scaffold.fa"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-scaffolds",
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
                      "op": "eq",
                      "ref": {
                        "input": "keep_contigs"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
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
                          "input": "test"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "resume"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/keep-scaffolds/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/keep-scaffolds/stdout.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/keep-scaffolds/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "pairs",
              "elements"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/keep-scaffolds/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/keep-scaffolds/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/keep-scaffolds/stderr.txt"
            ]
          },
          {
            "key": "pairs-only",
            "label": "Write pairwise intervals without decomposition",
            "doc": "Use --no-decomposition to retain the exact requested paired-interval file. Fresh output names avoid confusing an old .elem.txt with a result of this run.",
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
                "input": "skip"
              },
              {
                "input": "genomes"
              },
              {
                "input": "threads"
              },
              {
                "input": "temp"
              },
              {
                "input": "hard"
              },
              {
                "input": "keep_contigs"
              },
              {
                "input": "keep_temp"
              },
              {
                "input": "error"
              },
              {
                "input": "edit_error"
              },
              {
                "input": "chunk"
              },
              {
                "input": "kmer"
              },
              {
                "input": "winnow"
              },
              {
                "input": "ld"
              },
              {
                "input": "heap"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "skip"
              },
              {
                "input": "genomes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --no-decomposition to retain the exact requested paired-interval file. Fresh output names avoid confusing an old .elem.txt with a result of this run.",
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
                    "value": "catalog-pairs"
                  },
                  {
                    "ref": {
                      "input": "skip"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "first.fa"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pairs-only",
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
                      "op": "eq",
                      "ref": {
                        "input": "skip"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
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
                          "input": "test"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "resume"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/stdout.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "pairs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/extless-output/stderr.txt"
            ]
          },
          {
            "key": "retain",
            "label": "Retain an intermediate run",
            "doc": "Select --keep-temp to retain status and intermediate files. The fresh native child directory is named biser.*; stdout prints its actual path. The example creates the child under scratch so the CWL directory port can discover it.",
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
                "input": "temp"
              },
              {
                "input": "keep_temp"
              },
              {
                "input": "skip"
              },
              {
                "input": "genomes"
              },
              {
                "input": "threads"
              },
              {
                "input": "hard"
              },
              {
                "input": "keep_contigs"
              },
              {
                "input": "error"
              },
              {
                "input": "edit_error"
              },
              {
                "input": "chunk"
              },
              {
                "input": "kmer"
              },
              {
                "input": "winnow"
              },
              {
                "input": "ld"
              },
              {
                "input": "heap"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "keep_temp"
              },
              {
                "input": "genomes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select --keep-temp to retain status and intermediate files. The fresh native child directory is named biser.*; stdout prints its actual path. The example creates the child under scratch so the CWL directory port can discover it.",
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
                    "value": "pairs.bed"
                  },
                  {
                    "ref": {
                      "input": "temp"
                    },
                    "value": "scratch"
                  },
                  {
                    "ref": {
                      "input": "keep_temp"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "first.fa"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-retain",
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
                      "op": "eq",
                      "ref": {
                        "input": "keep_temp"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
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
                          "input": "test"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "resume"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/kept/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/kept/stdout.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/kept/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "pairs",
              "elements",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/kept/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/kept/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/kept/stderr.txt"
            ]
          },
          {
            "key": "resume",
            "label": "Continue a retained run",
            "doc": "Supply the private writable biser.* directory and the original genome files at their original paths with compatible settings. The output name may change. If you moved a product and reuse its old name, the cached translation can report success with the product still missing. A fresh output name regenerated the saved bytes in the checked run. Verify the output exists and matches the input. Replacing an assembly at the same path can silently return an old interval beyond its new sequence length. Start a fresh run when inputs change. Standard CWL staging may change paths and write access.",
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
                "input": "resume"
              },
              {
                "input": "skip"
              },
              {
                "input": "genomes"
              },
              {
                "input": "threads"
              },
              {
                "input": "temp"
              },
              {
                "input": "hard"
              },
              {
                "input": "keep_contigs"
              },
              {
                "input": "keep_temp"
              },
              {
                "input": "error"
              },
              {
                "input": "edit_error"
              },
              {
                "input": "chunk"
              },
              {
                "input": "kmer"
              },
              {
                "input": "winnow"
              },
              {
                "input": "ld"
              },
              {
                "input": "heap"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "resume"
              },
              {
                "input": "genomes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the private writable biser.* directory and the original genome files at their original paths with compatible settings. The output name may change. If you moved a product and reuse its old name, the cached translation can report success with the product still missing. A fresh output name regenerated the saved bytes in the checked run. Verify the output exists and matches the input. Replacing an assembly at the same path can silently return an old interval beyond its new sequence length. Start a fresh run when inputs change. Standard CWL staging may change paths and write access.",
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
                    "value": "pairs.bed"
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "retained-run"
                    }
                  },
                  {
                    "ref": {
                      "input": "skip"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "first.fa"
                      }
                    ]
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
                        "input": "resume"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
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
                          "input": "test"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task and leave other input modes unselected.",
                "evidence": [
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/resumed/command.json",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/resumed/stdout.txt",
                  "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/resumed/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "pairs",
              "elements",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/resumed/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/resumed/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/resumed/stderr.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The driver writes stage messages, timing, temporary locations and caught runtime errors to stdout. Parse the named interval file for duplication calls.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/site-packages/biser/__main__.py",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-help/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The argument parser and progress display write to stderr. A caught native runtime error can appear in stdout and a named file may already exist.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/site-packages/biser/__main__.py",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-help/stdout.txt",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "pairs",
            "label": "Pairwise duplication intervals",
            "doc": "The exact --output path holds headerless paired intervals. The first six columns locate both spans, followed by assembly pair and alignment details. In the artificial one-pair result 7400 minus 2401 equals 4999 bases on the first span. Row count measures pairs. Distinct pairs and their spans can overlap. The assembly-pair column distinguishes internal pairs from cross-genome hits. Empty cross-genome output does not establish sequence dissimilarity. Empty pair files can accompany both success and failure. The named port collects .bed files one or two visible levels below the job directory.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/site-packages/biser/__main__.py",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/outputs/pairs.bed",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/outputs/pairs.bed.elem.txt"
            ]
          },
          {
            "key": "elements",
            "label": "Elementary segments",
            "doc": "When decomposition finds clusters, inspect the output name plus .elem.txt for intervals, element identifiers and strands. The single-pair example has two rows carrying the same element ID. No rows or sidecar should be inferred solely from the pair-file row count. A hard-masked no-hit run can fail while copying this sidecar.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/site-packages/biser/__main__.py",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/outputs/pairs.bed",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/outputs/pairs.bed.elem.txt"
            ]
          },
          {
            "key": "scratch",
            "label": "Kept run state",
            "doc": "Use the actual temporary directory printed in stdout. It contains status markers, stage logs and intermediate alignments. Resume may modify it. Native status markers can skip writing a previously moved output at the original destination. Confirm the named product exists; selecting a fresh name can regenerate it. Cached work matched only by argument paths can be stale after an input is replaced. Only visible biser.* directories directly under the job or a child folder are collected.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/site-packages/biser/__main__.py",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/outputs/pairs.bed",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/outputs/pairs.bed.elem.txt"
            ]
          },
          {
            "key": "self-test",
            "label": "Native compatibility status",
            "doc": "The self-test checks the bundled compiled executable's hello response. A successful package emitted zero bytes of stdout and stderr; check its exit status.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/site-packages/biser/__main__.py",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/outputs/pairs.bed",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/native-01/one/outputs/pairs.bed.elem.txt"
            ]
          },
          {
            "key": "query-help",
            "label": "Read BISER help",
            "doc": "Read the BISER 1.4 option and positional-argument table in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-help/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-help/stdout.txt"
            ]
          },
          {
            "key": "query-version",
            "label": "Read the BISER version",
            "doc": "Read biser v1.4 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-version/command.json",
              "../../../../../../logs/bio/tools/biser/1.4-r2/rev-1/source/release-01/biser-version/stdout.txt"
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
