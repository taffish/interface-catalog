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
  "taffish:entryBasis": "The 0.2.9-r1 release supplies a platform-neutral wrapper source and publishes linux/amd64 and linux/arm64 images. Its Dockerfile pins the upstream commit and archive digest. Native help and the installed parser identify the package queries, native menu, native version and six Compleasm subcommands.",
  "taffish:app": {
    "repository": "https://github.com/taffish/compleasm",
    "name": "compleasm",
    "version": "0.2.9-r1",
    "command": "taf-compleasm"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a package task",
      "doc": "Read the packaging help on stdout. For native analysis select compleasm followed by its subcommand. The release publishes linux/amd64 and linux/arm64. The launcher leaves architecture selection to the backend. The standalone miniprot executable has its own command line.",
      "baseCommand": [
        "taf-compleasm",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the packaging help on stdout. For native analysis select compleasm followed by its subcommand. The release publishes linux/amd64 and linux/arm64. The launcher leaves architecture selection to the backend. The standalone miniprot executable has its own command line.",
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
          "doc": "Read the packaging help on stdout. For native analysis select compleasm followed by its subcommand. The release publishes linux/amd64 and linux/arm64. The launcher leaves architecture selection to the backend. The standalone miniprot executable has its own command line."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for packaging errors."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#compleasm",
            "#native-version",
            "#package-version",
            "#package-compile"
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
            "label": "Choose a package task",
            "doc": "Read the packaging help on stdout. For native analysis select compleasm followed by its subcommand. The release publishes linux/amd64 and linux/arm64. The launcher leaves architecture selection to the backend. The standalone miniprot executable has its own command line.",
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
                "doc": "Read the packaging help on stdout. For native analysis select compleasm followed by its subcommand. The release publishes linux/amd64 and linux/arm64. The launcher leaves architecture selection to the backend. The standalone miniprot executable has its own command line.",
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
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/host-01/host-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the packaging help on stdout. For native analysis select compleasm followed by its subcommand. The release publishes linux/amd64 and linux/arm64. The launcher leaves architecture selection to the backend. The standalone miniprot executable has its own command line.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for packaging errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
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
      "label": "Read the packaged version",
      "doc": "Print the repository, packaging version 0.2.9-r1 and command identity on stdout.",
      "baseCommand": [
        "taf-compleasm",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the repository, packaging version 0.2.9-r1 and command identity on stdout.",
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
          "doc": "Print the repository, packaging version 0.2.9-r1 and command identity on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for packaging errors."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the packaged version",
            "doc": "Print the repository, packaging version 0.2.9-r1 and command identity on stdout.",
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
                "doc": "Print the repository, packaging version 0.2.9-r1 and command identity on stdout.",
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
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/host-01/host-version",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the repository, packaging version 0.2.9-r1 and command identity on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for packaging errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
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
      "label": "Preview the default backend invocation",
      "doc": "Print the generated shell for the default command. The compiled script names the release image and passes the payload to the selected backend. Both linux/amd64 and linux/arm64 images are published.",
      "baseCommand": [
        "taf-compleasm",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the generated shell for the default command. The compiled script names the release image and passes the payload to the selected backend. Both linux/amd64 and linux/arm64 images are published.",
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
          "doc": "Print the generated shell for the default command. The compiled script names the release image and passes the payload to the selected backend. Both linux/amd64 and linux/arm64 images are published."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for packaging errors."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md"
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
            "label": "Preview the default backend invocation",
            "doc": "Print the generated shell for the default command. The compiled script names the release image and passes the payload to the selected backend. Both linux/amd64 and linux/arm64 images are published.",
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
                "doc": "Print the generated shell for the default command. The compiled script names the release image and passes the payload to the selected backend. Both linux/amd64 and linux/arm64 images are published.",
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
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/host-01/host-compile",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the generated shell for the default command. The compiled script names the release image and passes the payload to the selected backend. Both linux/amd64 and linux/arm64 images are published.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for packaging errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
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
      "id": "#compleasm",
      "class": "CommandLineTool",
      "label": "Choose a Compleasm subcommand",
      "doc": "Use taf-compleasm compleasm followed by the native subcommand. The wrapper also forwards taf-compleasm -- --help to the default native menu. Typing taf-compleasm run alone selects an executable named run.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the option grammar for this command and exit.\nValue: A switch with no value. Accepted spellings include -h, --help.\nIf omitted: Continue to the requested action. A bare native root prints its menu.\nConditions: No data files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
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
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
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
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#native-version",
            "#download",
            "#list",
            "#protein",
            "#miniprot",
            "#analyze",
            "#run"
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
            "label": "Choose a native subcommand",
            "doc": "Read the native menu. Choose run for assemblies, analyze for an existing translated alignment, protein for protein FASTA, miniprot for alignment, or list and download for lineage resources.",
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
                "doc": "Read the native menu. Choose run for assemblies, analyze for an existing translated alignment, protein for protein FASTA, miniprot for alignment, or list and download for lineage resources.",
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
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/root-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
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
      "id": "#download",
      "class": "CommandLineTool",
      "label": "Download lineage datasets",
      "doc": "The downloader checks the remote catalog checksum and reuses completed lineage markers. Fresh extraction retains lengths_cutoff when it is present in the lineage archive. Use a writable cache.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "download"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the option grammar for this command and exit.\nValue: A switch with no value. Accepted spellings include -h, --help.\nIf omitted: Continue to the requested action. A bare native root prints its menu.\nConditions: No data files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "lineages",
          "label": "Lineages to download",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 150,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Populate or reuse cache entries for the named lineage sets.\nValue: One or more names as individual arguments. A single argument may also contain comma-separated names.\nIf omitted: Download requires at least one name.\nConditions: Upstream also consults metadata, placement and the default eukaryota lineage. Provide a writable persistent directory for fresh downloads.\nExample: Use [\"toy\", \"eukaryota\"] with the prepared test cache."
        },
        {
          "id": "library_location",
          "label": "Native library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a path visible to the release executable for its lineage cache.\nValue: One path string in the backend filesystem. It may name the persistent writable destination for a new cache. Accepted spellings include -L, --library_path.\nIf omitted: Use mb_downloads in the working directory.\nConditions: A writable cache and the public catalog hash are needed even when lineage markers exist. The job must have access to this exact path.\nExample: Use new-cache to populate a writable cache below the job directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "Database edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the lineage directory and local marker suffix for the database edition.\nValue: An edition string. The release documents odb10, odb12 and odb12.2. Choose the edition matching the prepared lineage.\nIf omitted: Use odb12.\nConditions: ODB10 reads four length-cutoff columns. ODB12 and ODB12.2 read three. ODB12.2 evaluates the full target protein length. The other editions evaluate the matched HMM length. When a marker has no length cutoff, the threshold is 80% of model length.\nExample: Use odb10 with toy_odb10, odb12 with toy_odb12, or odb12.2 with toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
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
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md"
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
                "input": "lineages"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-lineages",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "lineages"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "lineages"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "Supply the lineages required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read this command's help",
            "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                "input": "lineages"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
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
                "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/download-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "cached",
            "label": "Reuse prepared lineage data",
            "doc": "Give one or more lineage names and a writable prepared cache. The public checksum is fetched first. Matching metadata and completed lineage markers skip the corresponding data downloads. Inspect the unpacked files before analysis.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "lineages"
              },
              {
                "input": "library_location"
              },
              {
                "input": "help"
              },
              {
                "input": "odb"
              }
            ],
            "common": [
              {
                "input": "lineages"
              },
              {
                "input": "library_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give one or more lineage names and a writable prepared cache. The public checksum is fetched first. Matching metadata and completed lineage markers skip the corresponding data downloads. Inspect the unpacked files before analysis.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "lineages"
                    },
                    "value": [
                      "toy",
                      "eukaryota"
                    ]
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  }
                ]
              },
              {
                "key": "comma",
                "doc": "One comma-separated argument selects the same two cached lineages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "lineages"
                    },
                    "value": [
                      "toy,eukaryota"
                    ]
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cached",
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
                            "input": "lineages"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "lineages"
                          },
                          "min": 1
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/download-cache",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "fresh",
            "label": "Populate a writable lineage cache",
            "doc": "Give a lineage name and a writable directory. A fresh download needs access to catalog, placement, eukaryota and the selected lineage. If the first hash lookup fails without a connection, the new directory can exist while the catalog and its temporary marker are absent.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "lineages"
              },
              {
                "input": "library_location"
              },
              {
                "input": "help"
              },
              {
                "input": "odb"
              }
            ],
            "common": [
              {
                "input": "lineages"
              },
              {
                "input": "library_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a lineage name and a writable directory. A fresh download needs access to catalog, placement, eukaryota and the selected lineage. If the first hash lookup fails without a connection, the new directory can exist while the catalog and its temporary marker are absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "lineages"
                    },
                    "value": [
                      "eukaryota"
                    ]
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "new-cache"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fresh",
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
                            "input": "lineages"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "lineages"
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
                            "input": "library_location"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "library_location"
                          },
                          "value": ""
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/download-fresh",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "cache",
            "label": "Lineage cache",
            "doc": "Even a completed cache receives a checksum lookup. A changed catalog can create file_versions.tsv.tmp, and a failed first hash lookup may leave only the new directory. Inspect the actual catalog and extracted lineage or placement files.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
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
      "id": "#list",
      "class": "CommandLineTool",
      "label": "List lineages",
      "doc": "Local-only listing reads filenames. The remote section also retrieves and writes the catalog checksum before printing the catalog entries.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "list"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the option grammar for this command and exit.\nValue: A switch with no value. Accepted spellings include -h, --help.\nIf omitted: Continue to the requested action. A bare native root prints its menu.\nConditions: No data files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "remote",
          "label": "List catalog entries",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--remote"
          },
          "doc": "Purpose: Print lineage keys from file_versions.tsv.\nValue: A switch taking no value.\nIf omitted: Omit the catalog section.\nConditions: Even a marked catalog requests the remote hash and needs a writable location. Combine with --local to print both sections.\nExample: Enable --remote with /lineage-cache accessible for writing.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remote"
          }
        },
        {
          "id": "local",
          "label": "List locally marked lineages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--local"
          },
          "doc": "Purpose: Print names inferred from the cache completion-marker filenames.\nValue: A switch taking no value.\nIf omitted: Omit the local section.\nConditions: Supply -L explicitly. The marker can exist without a usable lineage directory. The native listing follows filesystem order.\nExample: Enable --local and select library.",
          "taffish:cli": {
            "origin": "local",
            "long": "--local"
          }
        },
        {
          "id": "odb",
          "label": "Database edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the lineage directory and local marker suffix for the database edition.\nValue: An edition string. The release documents odb10, odb12 and odb12.2. Choose the edition matching the prepared lineage.\nIf omitted: Use odb12.\nConditions: ODB10 reads four length-cutoff columns. ODB12 and ODB12.2 read three. ODB12.2 evaluates the full target protein length. The other editions evaluate the matched HMM length. When a marker has no length cutoff, the threshold is 80% of model length.\nExample: Use odb10 with toy_odb10, odb12 with toy_odb12, or odb12.2 with toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "library_path",
          "label": "Existing lineage library",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 15,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply an existing library as a staged directory.\nValue: An existing Directory containing the required unpacked members. Accepted spellings include -L, --library_path.\nIf omitted: A local listing requires an explicit directory. A remote-only listing uses mb_downloads in the working directory.\nConditions: Local-only listing reads names. Remote listing retrieves the checksum and writes it into a writable cache. The staged directory suits read-only access. Use the path field when the operation writes.\nExample: Use the prepared directory library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Native library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 16,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a path visible to the release executable for its lineage cache.\nValue: One path string in the backend filesystem. It may name the persistent writable destination for a new cache. Accepted spellings include -L, --library_path.\nIf omitted: A local listing requires an explicit directory. A remote-only listing uses mb_downloads in the working directory.\nConditions: Local-only listing reads names. Remote listing retrieves the checksum and writes it into a writable cache. The job must have access to this exact path.\nExample: Use . to list the markers in the current job directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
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
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md"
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
                "input": "remote"
              },
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-library",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Use one representation for the single native library argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "list-mode",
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
                        "input": "remote"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "remote"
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
                        "input": "local"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "local"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Select a local list, the catalog, or both.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          },
          {
            "key": "local-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "library_path"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "library_location"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "library_location"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "doc": "Local listing requires an explicit library path.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
                        "input": "local"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "local"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "remote-writable-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "library_path"
                }
              }
            },
            "doc": "In this form the staged directory is read-only. Use a writable backend path for the remote catalog checksum.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
                        "input": "remote"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "remote"
                      },
                      "value": true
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
            "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                "input": "remote"
              },
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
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
                "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/list-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "local",
            "label": "List locally marked lineages",
            "doc": "Read marker filenames ending in the selected edition and print lineage stems on stdout. Check the unpacked data before using any listed lineage.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "local"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "remote"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "local"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read marker filenames ending in the selected edition and print lineage stems on stdout. Check the unpacked data before using any listed lineage.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "library"
                    }
                  }
                ]
              },
              {
                "key": "path",
                "doc": "Inspect the current job directory. A directory without matching markers prints only the heading.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "dotted",
                "doc": "List local completion markers ending in _odb12.2.done.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "library"
                    }
                  }
                ]
              },
              {
                "key": "odb10",
                "doc": "Inspect the ODB10 completion-marker filenames in the same directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb10"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "library"
                    }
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "local"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "local"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "library_path"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "library_location"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "library_location"
                              },
                              "value": ""
                            }
                          ]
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
                              "input": "remote"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "remote"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/list-local",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "remote",
            "label": "List lineages in the catalog",
            "doc": "The executable always requests the public catalog checksum and writes file_versions.tsv.hash in the cache. A matching hash reuses the saved catalog. A standard network lookup failure interrupts this operation even when file_versions.tsv.done exists. Read the remote section on stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "remote"
              },
              {
                "input": "library_location"
              },
              {
                "input": "help"
              },
              {
                "input": "local"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_path"
              }
            ],
            "common": [
              {
                "input": "remote"
              },
              {
                "input": "library_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The executable always requests the public catalog checksum and writes file_versions.tsv.hash in the cache. A matching hash reuses the saved catalog. A standard network lookup failure interrupts this operation even when file_versions.tsv.done exists. Read the remote section on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "remote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "remote"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "remote"
                          },
                          "value": true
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
                              "input": "local"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "local"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/list-remote",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "both",
            "label": "Read local names and catalog entries together",
            "doc": "Print the local marker list first and the catalog keys second. Supply an explicit writable library and a reachable checksum. The local section can appear even when the catalog check subsequently fails.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "local"
              },
              {
                "input": "remote"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              },
              {
                "input": "help"
              },
              {
                "input": "library_path"
              }
            ],
            "common": [
              {
                "input": "local"
              },
              {
                "input": "remote"
              },
              {
                "input": "odb"
              },
              {
                "input": "library_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the local marker list first and the catalog keys second. Supply an explicit writable library and a reachable checksum. The local section can appear even when the catalog check subsequently fails.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "local"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "remote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-both",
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
                            "input": "local"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "local"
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
                            "input": "remote"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "remote"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "library_path"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "library_location"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "library_location"
                              },
                              "value": ""
                            }
                          ]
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/list-both",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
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
      "id": "#protein",
      "class": "CommandLineTool",
      "label": "Assess protein completeness",
      "doc": "Read summary.txt and full_table.tsv in the output root. N counts distinct short marker IDs shared by the profile set and the cutoff table. Two matching proteins can give two rows for one duplicated marker. In <lineage>_hmmsearch_output/*.out, column one is the sample protein and column four is the HMM query name. Full ODB10 profile IDs are normalized to their short score-cutoff keys. A hit with an unknown key can raise KeyError. ODB12.2 classifies completeness by target protein length while the Length column reports matched model length.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "protein"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the option grammar for this command and exit.\nValue: A switch with no value. Accepted spellings include -h, --help.\nIf omitted: Continue to the requested action. A bare native root prints its menu.\nConditions: No data files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "proteins",
          "label": "Proteins to assess",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-p",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Check the predicted proteins for conserved lineage markers.\nValue: One protein FASTA with identifiers for individual proteins. Accepted spellings include -p, --proteins.\nIf omitted: Protein assessment requires this file.\nConditions: A matching marker profile can label multiple distinct protein IDs as copies of the same marker.\nExample: Use proteins.faa for one copy or paired.faa for the two-copy control.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--proteins"
          }
        },
        {
          "id": "lineage",
          "label": "Lineage name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the reference marker set used for the completeness assessment.\nValue: A lineage stem. This version takes the portion before the first underscore and appends the chosen database edition. Accepted spellings include -l, --lineage.\nIf omitted: This operation requires a lineage.\nConditions: Supply matching marker profiles and score cutoffs. Full ODB10 profile IDs are supported. Protein mode takes the part of the profile name before 'at' as its score-cutoff key.\nExample: Use toy with the toy_odb12 control library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--lineage"
          }
        },
        {
          "id": "outdir",
          "label": "Result directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where this operation writes its results.\nValue: A writable path visible to the executable. A simple relative name writes below the job directory. Accepted spellings include -o, --outdir.\nIf omitted: An output directory name is required.\nConditions: Use a new directory with an existing parent. Protein appends a new summary block and writes a new full table.\nExample: Use results in a fresh job directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--outdir"
          }
        },
        {
          "id": "threads",
          "label": "Worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers for this command.\nValue: A positive integer count. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Allow at least one worker. Individual marker searches can use one CPU each.\nExample: Use 1 for the single-marker example.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "library_location",
          "label": "Native library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 19,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a path visible to the release executable for its lineage cache.\nValue: One path string in the backend filesystem. It may name the persistent writable destination for a new cache. Accepted spellings include -L, --library_path.\nIf omitted: Use mb_downloads in the working directory.\nConditions: Protein mode checks the remote catalog hash, writes the returned hash and then initializes the selected lineage, eukaryota and placement resources. The job must have access to this exact path.\nExample: Use /lineage-cache for the mounted, completed marker library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "Database edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the lineage directory and local marker suffix for the database edition.\nValue: An edition string. The release documents odb10, odb12 and odb12.2. Choose the edition matching the prepared lineage.\nIf omitted: Use odb12.\nConditions: ODB10 reads four length-cutoff columns. ODB12 and ODB12.2 read three. ODB12.2 evaluates the full target protein length. The other editions evaluate the matched HMM length. When a marker has no length cutoff, the threshold is 80% of model length.\nExample: Use odb10 with toy_odb10, odb12 with toy_odb12, or odb12.2 with toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "hmmsearch_execute_path",
          "label": "hmmsearch location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--hmmsearch_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the executable Compleasm invokes for this stage.\nValue: One executable path within the backend runtime.\nIf omitted: Search for the program in the locations checked by the release.\nConditions: The dependency must be executable within the backend. Use a path without whitespace.\nExample: Use /opt/conda/bin/hmmsearch in the fixed image.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmsearch_execute_path"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "Read summary.txt and full_table.tsv in the output root. N counts distinct short marker IDs shared by the profile set and the cutoff table. Two matching proteins can give two rows for one duplicated marker. In <lineage>_hmmsearch_output/*.out, column one is the sample protein and column four is the HMM query name. Full ODB10 profile IDs are normalized to their short score-cutoff keys. A hit with an unknown key can raise KeyError. ODB12.2 classifies completeness by target protein length while the Length column reports matched model length.",
          "outputBinding": {
            "glob": [
              "*/summary.txt",
              "*/full_table.tsv",
              "*/protein_hmmsearch.done"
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
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects the named primary files when the result directory is one job-relative path component. Retrieve other intermediates, absolute destinations and deeper paths from the chosen output directory."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md"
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
                "input": "proteins"
              },
              {
                "input": "lineage"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-proteins",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "proteins"
              }
            },
            "doc": "Supply the proteins required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          },
          {
            "key": "needs-lineage",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "lineage"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "lineage"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Supply the lineage required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          },
          {
            "key": "needs-outdir",
            "severity": "error",
            "assert": {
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
            "doc": "Supply the outdir required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
            "doc": "Protein marker searches require at least one worker.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "threads"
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
            "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                "input": "proteins"
              },
              {
                "input": "lineage"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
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
                "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/protein-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "proteome",
            "label": "Assess a predicted protein set",
            "doc": "Supply protein FASTA, a writable cache and access to the catalog checksum. Read results/summary.txt for marker counts and results/full_table.tsv for protein assignments. The single-marker example has one single-copy marker. Reusing the directory appends a summary block.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "proteins"
              },
              {
                "input": "outdir"
              },
              {
                "input": "lineage"
              },
              {
                "input": "library_location"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              }
            ],
            "common": [
              {
                "input": "proteins"
              },
              {
                "input": "outdir"
              },
              {
                "input": "lineage"
              },
              {
                "input": "library_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply protein FASTA, a writable cache and access to the catalog checksum. Read results/summary.txt for marker counts and results/full_table.tsv for protein assignments. The single-marker example has one single-copy marker. Reusing the directory appends a summary block.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  }
                ]
              },
              {
                "key": "dotted",
                "doc": "Assess the same proteins with the prepared toy_odb12.2 marker set in /lineage-cache.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  }
                ]
              },
              {
                "key": "odb10",
                "doc": "Use the full ODB10 profile identifier and four-column length cutoffs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb10"
                  }
                ]
              },
              {
                "key": "legacy_length",
                "doc": "On the extended partial match, ODB10 uses matched model length and the four-column length cutoff. Inspect the Fragmented result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "extended.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb10"
                  }
                ]
              },
              {
                "key": "matched_length",
                "doc": "On the extended partial match, ODB12 compares matched model length. Inspect the Fragmented result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "extended.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12"
                  }
                ]
              },
              {
                "key": "target_length",
                "doc": "Use the same extended protein with ODB12.2. The full target length qualifies it as Single although the reported matched Length remains short.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "extended.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  }
                ]
              },
              {
                "key": "copies",
                "doc": "Two matching protein IDs produce two Duplicated rows but count as one duplicated marker.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12"
                  },
                  {
                    "ref": {
                      "input": "hmmsearch_execute_path"
                    },
                    "value": "/opt/conda/bin/hmmsearch"
                  }
                ]
              },
              {
                "key": "fragment",
                "doc": "A half-length copy of the test protein yields one Fragmented row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "fragment.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12"
                  },
                  {
                    "ref": {
                      "input": "hmmsearch_execute_path"
                    },
                    "value": "/opt/conda/bin/hmmsearch"
                  }
                ]
              },
              {
                "key": "missing",
                "doc": "A short no-hit control yields one Missing marker with no assigned protein.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "no-hit.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12"
                  },
                  {
                    "ref": {
                      "input": "hmmsearch_execute_path"
                    },
                    "value": "/opt/conda/bin/hmmsearch"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-proteome",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "proteins"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/protein",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Read the result files",
            "doc": "Read summary.txt and full_table.tsv in the output root. N counts distinct short marker IDs shared by the profile set and the cutoff table. Two matching proteins can give two rows for one duplicated marker. In <lineage>_hmmsearch_output/*.out, column one is the sample protein and column four is the HMM query name. Full ODB10 profile IDs are normalized to their short score-cutoff keys. A hit with an unknown key can raise KeyError. ODB12.2 classifies completeness by target protein length while the Length column reports matched model length.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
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
      "id": "#miniprot",
      "class": "CommandLineTool",
      "label": "Align reference proteins",
      "doc": "The named directory holds miniprot_output.gff and miniprot.done after a new successful alignment. Verify the GFF itself before reuse.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "miniprot"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the option grammar for this command and exit.\nValue: A switch with no value. Accepted spellings include -h, --help.\nIf omitted: Continue to the requested action. A bare native root prints its menu.\nConditions: No data files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "assembly",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Align reference proteins against this assembled genome.\nValue: One readable nucleotide FASTA. Its sequence names identify contigs in the alignment. Accepted spellings include -a, --assembly.\nIf omitted: The assembly is required to run the alignment.\nConditions: Use a backend-visible path without whitespace. Later contig selection uses the sequence identifiers.\nExample: Use genome.fa with contig chr1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--assembly"
          }
        },
        {
          "id": "protein",
          "label": "Reference protein FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-p",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the protein queries to align to the assembly.\nValue: One protein FASTA. Preserve the marker identifiers when the GFF will be used by analyze. Accepted spellings include -p, --protein.\nIf omitted: Alignment requires a reference protein file.\nConditions: The reference and the downstream lineage must use matching marker identifiers.\nExample: Use reference.faa from the chosen marker library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--protein"
          }
        },
        {
          "id": "outdir",
          "label": "Result directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where this operation writes its results.\nValue: A writable path visible to the executable. A simple relative name writes below the job directory. Accepted spellings include -o, --outdir.\nIf omitted: An output directory name is required.\nConditions: Use a new directory with an existing parent. A pre-existing miniprot.done skips alignment even when the GFF is missing.\nExample: Use results in a fresh job directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--outdir"
          }
        },
        {
          "id": "threads",
          "label": "Worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers for this command.\nValue: A positive integer count. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Allow at least one worker. Individual marker searches can use one CPU each.\nExample: Use 1 for the single-marker example.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "outs",
          "label": "Alignment score fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--outs"
          },
          "doc": "Purpose: Pass the secondary-alignment score ratio to miniprot.\nValue: A real number relative to the best score.\nIf omitted: Pass 0.95.\nConditions: The emitted miniprot command includes this fraction even when the user omits it.\nExample: Use 0.8 to supply an explicit ratio.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outs"
          }
        },
        {
          "id": "miniprot_execute_path",
          "label": "miniprot location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--miniprot_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the executable Compleasm invokes for this stage.\nValue: One executable path within the backend runtime.\nIf omitted: Search for the program in the locations checked by the release.\nConditions: The dependency must be executable within the backend. Use a path without whitespace.\nExample: Use /opt/conda/bin/miniprot in the fixed image.",
          "taffish:cli": {
            "origin": "local",
            "long": "--miniprot_execute_path"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "The named directory holds miniprot_output.gff and miniprot.done after a new successful alignment. Verify the GFF itself before reuse.",
          "outputBinding": {
            "glob": [
              "*/miniprot_output.gff",
              "*/miniprot.done"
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
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects the named primary files when the result directory is one job-relative path component. Retrieve other intermediates, absolute destinations and deeper paths from the chosen output directory."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md"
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
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-assembly",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "assembly"
              }
            },
            "doc": "Supply the assembly required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          },
          {
            "key": "needs-protein",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "protein"
              }
            },
            "doc": "Supply the protein required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          },
          {
            "key": "needs-outdir",
            "severity": "error",
            "assert": {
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
            "doc": "Supply the outdir required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read this command's help",
            "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              },
              {
                "input": "threads"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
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
                "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/miniprot-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "align",
            "label": "Align reference proteins to an assembly",
            "doc": "Provide assembly and reference protein FASTA. Inspect results/miniprot_output.gff for the alignment and translation records. A pre-existing miniprot.done alone can skip the command even when the GFF is absent.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              }
            ],
            "common": [
              {
                "input": "assembly"
              },
              {
                "input": "protein"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide assembly and reference protein FASTA. Inspect results/miniprot_output.gff for the alignment and translation records. A pre-existing miniprot.done alone can skip the command even when the GFF is absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  }
                ]
              },
              {
                "key": "options",
                "doc": "Set one worker, an explicit miniprot executable and a ratio of 0.8.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "outs"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "miniprot_execute_path"
                    },
                    "value": "/opt/conda/bin/miniprot"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-align",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assembly"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "protein"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/align",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Read the result files",
            "doc": "The named directory holds miniprot_output.gff and miniprot.done after a new successful alignment. Verify the GFF itself before reuse.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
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
      "id": "#analyze",
      "class": "CommandLineTool",
      "label": "Classify an existing alignment",
      "doc": "Read summary.txt and the lineage subdirectory's full_table.tsv, BUSCO-format table, detected genes and marker sequences. Repeat analyses append another summary block. Inspect the translated alignment, scores_cutoff and column four of hmmer_output/*.out when checking N and Missing rows. A full marker ID or its short form can identify a hit. A different ID can produce a Missing row even when the command exits successfully.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "analyze"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the option grammar for this command and exit.\nValue: A switch with no value. Accepted spellings include -h, --help.\nIf omitted: Continue to the requested action. A bare native root prints its menu.\nConditions: No data files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "gff",
          "label": "Translated miniprot alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Classify an existing protein-to-genome alignment.\nValue: One GFF containing miniprot PAF and translation records and reference marker identifiers. Accepted spellings include -g, --gff.\nIf omitted: The analyze operation requires an existing alignment.\nConditions: Use the same reference markers and lineage as the alignment. An ordinary feature-only GFF lacks required records.\nExample: Use alignment.gff, the example name for the miniprot subcommand's results/miniprot_output.gff.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g",
            "long": "--gff"
          }
        },
        {
          "id": "lineage",
          "label": "Lineage name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the reference marker set used for the completeness assessment.\nValue: A lineage stem. This version takes the portion before the first underscore and appends the chosen database edition. Accepted spellings include -l, --lineage.\nIf omitted: This operation requires a lineage.\nConditions: Supply matching marker profiles and score cutoffs. Full ODB10 profile IDs are supported. Protein mode takes the part of the profile name before 'at' as its score-cutoff key.\nExample: Use toy with the toy_odb12 control library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--lineage"
          }
        },
        {
          "id": "output_dir",
          "label": "Result directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where this operation writes its results.\nValue: A writable path visible to the executable. A simple relative name writes below the job directory. Accepted spellings include -o, --output_dir.\nIf omitted: An output directory name is required.\nConditions: Use a new directory with an existing parent. Analyze appends a summary block and can reuse search intermediates in this directory.\nExample: Use results in a fresh job directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output_dir"
          }
        },
        {
          "id": "threads",
          "label": "Worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers for this command.\nValue: A positive integer count. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Allow at least one worker. Individual marker searches can use one CPU each.\nExample: Use 1 for the single-marker example.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "library_path",
          "label": "Existing lineage library",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply an existing library as a staged directory.\nValue: An existing Directory containing the required unpacked members. Accepted spellings include -L, --library_path.\nIf omitted: Use mb_downloads in the working directory.\nConditions: Analyze reads the unpacked lineage directly. The reference identifiers must match the supplied GFF. The staged directory suits read-only access. Use the path field when the operation writes.\nExample: Use the prepared directory library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "library_location",
          "label": "Native library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 19,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a path visible to the release executable for its lineage cache.\nValue: One path string in the backend filesystem. It may name the persistent writable destination for a new cache. Accepted spellings include -L, --library_path.\nIf omitted: Use mb_downloads in the working directory.\nConditions: Analyze reads the unpacked lineage directly. The reference identifiers must match the supplied GFF. The job must have access to this exact path.\nExample: Use /lineage-cache for a prepared lineage already mounted inside the backend.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "Database edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the lineage directory and local marker suffix for the database edition.\nValue: An edition string. The release documents odb10, odb12 and odb12.2. Choose the edition matching the prepared lineage.\nIf omitted: Use odb12.\nConditions: ODB10 reads four length-cutoff columns. ODB12 and ODB12.2 read three. ODB12.2 evaluates the full target protein length. The other editions evaluate the matched HMM length. When a marker has no length cutoff, the threshold is 80% of model length.\nExample: Use odb10 with toy_odb10, odb12 with toy_odb12, or odb12.2 with toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "hmmsearch_execute_path",
          "label": "hmmsearch location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--hmmsearch_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the executable Compleasm invokes for this stage.\nValue: One executable path within the backend runtime.\nIf omitted: Search for the program in the locations checked by the release.\nConditions: The dependency must be executable within the backend. Use a path without whitespace.\nExample: Use /opt/conda/bin/hmmsearch in the fixed image.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmsearch_execute_path"
          }
        },
        {
          "id": "specified_contigs",
          "label": "Contigs to assess",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--specified_contigs",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Restrict eligible alignments to the selected contig identifiers.\nValue: One or more separate contig names from the alignment.\nIf omitted: Consider all contigs.\nConditions: With reliable hits, a selection matching no observed contig raises an error. The marker denominator can still include other markers.\nExample: Use [\"chr1\", \"unused\"] with an alignment containing chr1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--specified_contigs"
          }
        },
        {
          "id": "retrocopy",
          "label": "Report retrocopies separately",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--retrocopy"
          },
          "doc": "Purpose: Show a separate R category for classified retrocopies in the assembly result.\nValue: A switch taking no value.\nIf omitted: Include retrocopies with duplicates in the summary.\nConditions: Only the assembly classification path has this category.\nExample: Enable --retrocopy when scoring chr1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--retrocopy"
          }
        },
        {
          "id": "min_diff",
          "label": "Candidate separation",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--min_diff"
          },
          "doc": "Purpose: Set the relative separation used to compare the best and competing records.\nValue: A real number expressed as a fraction.\nIf omitted: The CLI uses 0.2.\nConditions: The comparison applies during assembly hit classification.\nExample: Use 0.1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_diff"
          }
        },
        {
          "id": "min_identity",
          "label": "Identity compatibility parameter",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--min_identity"
          },
          "doc": "Purpose: Accept an identity threshold supplied by an existing invocation.\nValue: A real number expressed as a fraction.\nIf omitted: The CLI uses 0.4.\nConditions: The active marker classifier sets its internal identity argument to zero. The identity filter in the helper is commented out.\nExample: Use 0.99.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_identity"
          }
        },
        {
          "id": "min_length_percent",
          "label": "Length fraction compatibility parameter",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--min_length_percent"
          },
          "doc": "Purpose: Pass the CLI's nominal minimum fraction of protein length.\nValue: A real number expressed as a fraction.\nIf omitted: The CLI uses 0.6.\nConditions: The parser stores this value. The active classification uses the ODB edition and the lineage length cutoff when available. The fallback threshold is 0.8 times model length.\nExample: Use 0.99.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length_percent"
          }
        },
        {
          "id": "min_complete",
          "label": "Completeness compatibility parameter",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--min_complete"
          },
          "doc": "Purpose: Supply the nominal complete-gene threshold accepted by the parser.\nValue: A real number expressed as a fraction.\nIf omitted: The CLI uses 0.9.\nConditions: The executed classification path passes a local zero and uses by_length=True. This release does not emit a deprecation warning for an explicit value.\nExample: Use 0.91.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_complete"
          }
        },
        {
          "id": "min_rise",
          "label": "Length advantage for competing hits",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--min_rise"
          },
          "doc": "Purpose: Set the extra relative length needed for a competing classification to take precedence.\nValue: A real number expressed as a fraction.\nIf omitted: The CLI uses 0.5.\nConditions: The value affects competing categories in assembly classification.\nExample: Use 0.7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_rise"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "Read summary.txt and the lineage subdirectory's full_table.tsv, BUSCO-format table, detected genes and marker sequences. Repeat analyses append another summary block. Inspect the translated alignment, scores_cutoff and column four of hmmer_output/*.out when checking N and Missing rows. A full marker ID or its short form can identify a hit. A different ID can produce a Missing row even when the command exits successfully.",
          "outputBinding": {
            "glob": [
              "*/summary.txt",
              "*/*/full_table.tsv",
              "*/*/full_table_busco_format.tsv",
              "*/*/detected_genes.gff",
              "*/*/gene_marker.fasta",
              "*/*/translated_protein.fasta"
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
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects the named primary files when the result directory is one job-relative path component. Retrieve other intermediates, absolute destinations and deeper paths from the chosen output directory."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md"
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
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-gff",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "gff"
              }
            },
            "doc": "Supply the gff required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          },
          {
            "key": "needs-lineage",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "lineage"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "lineage"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Supply the lineage required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          },
          {
            "key": "needs-output-dir",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "output_dir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "output_dir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Supply the output_dir required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          },
          {
            "key": "one-library",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "library_location"
                    }
                  }
                ]
              }
            },
            "doc": "Use one representation for the single native library argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "contig-names",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "specified_contigs"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "Supply at least one contig name when this option is present.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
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
            "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_path"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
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
                "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/analyze-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "score",
            "label": "Score an existing alignment",
            "doc": "Use a translation-bearing miniprot GFF and its unpacked lineage. Analyze reads those files directly. Find the summary under results and both tables under results/toy_odb12. On reuse it appends another summary block.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "library_path"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "library_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a translation-bearing miniprot GFF and its unpacked lineage. Analyze reads those files directly. Find the summary under results and both tables under results/toy_odb12. On reuse it appends another summary block.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "library"
                    }
                  }
                ]
              },
              {
                "key": "mounted",
                "doc": "Read the same unpacked reference files from a cache already visible inside the backend at /lineage-cache.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  }
                ]
              },
              {
                "key": "dotted",
                "doc": "Read an existing alignment using a prepared toy_odb12.2 directory, without a catalog hash request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "library"
                    }
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  }
                ]
              },
              {
                "key": "odb10",
                "doc": "Read the same alignment directly against the four-column toy_odb10 library and inspect results/toy_odb10/full_table.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "library"
                    }
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb10"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-score",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gff"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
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
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
                          },
                          "value": ""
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
                              "input": "specified_contigs"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "specified_contigs"
                            },
                            "min": 1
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/analyze",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "contigs",
            "label": "Score alignments on selected contigs",
            "doc": "Give one or more exact contig identifiers. With reliable hits at least one supplied contig must be present. Inspect the lineage table for the loci actually retained. The example keeps chr1 and also reports R.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "library_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              },
              {
                "input": "threads"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "help"
              },
              {
                "input": "library_location"
              }
            ],
            "common": [
              {
                "input": "gff"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "library_path"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              },
              {
                "input": "threads"
              },
              {
                "input": "odb"
              },
              {
                "input": "hmmsearch_execute_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give one or more exact contig identifiers. With reliable hits at least one supplied contig must be present. Inspect the lineage table for the loci actually retained. The example keeps chr1 and also reports R.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "library_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "library"
                    }
                  },
                  {
                    "ref": {
                      "input": "specified_contigs"
                    },
                    "value": [
                      "chr1",
                      "unused"
                    ]
                  },
                  {
                    "ref": {
                      "input": "retrocopy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "min_diff"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "min_identity"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_length_percent"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_complete"
                    },
                    "value": 0.91
                  },
                  {
                    "ref": {
                      "input": "min_rise"
                    },
                    "value": 0.7
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12"
                  },
                  {
                    "ref": {
                      "input": "hmmsearch_execute_path"
                    },
                    "value": "/opt/conda/bin/hmmsearch"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-contigs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gff"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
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
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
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
                            "input": "specified_contigs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "specified_contigs"
                          },
                          "min": 1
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/analyze-contigs",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Read the result files",
            "doc": "Read summary.txt and the lineage subdirectory's full_table.tsv, BUSCO-format table, detected genes and marker sequences. Repeat analyses append another summary block. Inspect the translated alignment, scores_cutoff and column four of hmmer_output/*.out when checking N and Missing rows. A full marker ID or its short form can identify a hit. A different ID can produce a Missing row even when the command exits successfully.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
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
      "id": "#run",
      "class": "CommandLineTool",
      "label": "Assess assembly completeness",
      "doc": "Inspect summary.txt in the output root and the selected lineage's full_table.tsv, BUSCO-format table, detected genes, marker proteins and miniprot alignment. N counts distinct alignment marker identifiers also present in the score cutoffs. It can differ from the dataset metadata count.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "run"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -100,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the option grammar for this command and exit.\nValue: A switch with no value. Accepted spellings include -h, --help.\nIf omitted: Continue to the requested action. A bare native root prints its menu.\nConditions: No data files or library are needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "assembly_path",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Align reference proteins against this assembled genome.\nValue: One readable nucleotide FASTA. Its sequence names identify contigs in the alignment. Accepted spellings include -a, --assembly_path.\nIf omitted: The assembly is required to run the alignment.\nConditions: Use a backend-visible path without whitespace. Later contig selection uses the sequence identifiers.\nExample: Use genome.fa with contig chr1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--assembly_path"
          }
        },
        {
          "id": "output_dir",
          "label": "Result directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where this operation writes its results.\nValue: A writable path visible to the executable. A simple relative name writes below the job directory. Accepted spellings include -o, --output_dir.\nIf omitted: An output directory name is required.\nConditions: Use a new directory with an existing parent. Run replaces a previous summary and may reuse alignment and marker-search intermediates.\nExample: Use results in a fresh job directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output_dir"
          }
        },
        {
          "id": "threads",
          "label": "Worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-t"
          },
          "doc": "Purpose: Set alignment threads or the number of parallel marker-search workers for this command.\nValue: A positive integer count. Accepted spellings include -t, --threads.\nIf omitted: Use one worker.\nConditions: Allow at least one worker. Individual marker searches can use one CPU each.\nExample: Use 1 for the single-marker example.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "lineage",
          "label": "Lineage name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the reference marker set used for the completeness assessment.\nValue: A lineage stem. This version takes the portion before the first underscore and appends the chosen database edition. Accepted spellings include -l, --lineage.\nIf omitted: Select --autolineage if omitting a named lineage.\nConditions: Supply matching marker profiles and score cutoffs. Full ODB10 profile IDs are supported. Protein mode takes the part of the profile name before 'at' as its score-cutoff key.\nExample: Use toy with the toy_odb12 control library.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--lineage"
          }
        },
        {
          "id": "library_location",
          "label": "Native library path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 19,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a path visible to the release executable for its lineage cache.\nValue: One path string in the backend filesystem. It may name the persistent writable destination for a new cache. Accepted spellings include -L, --library_path.\nIf omitted: Use mb_downloads in the working directory.\nConditions: Both modes check the public catalog hash and need a writable cache. Automatic placement can remove and recreate its completion marker. The job must have access to this exact path.\nExample: Use /lineage-cache for the pre-mounted writable automatic-placement cache.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--library_path"
          }
        },
        {
          "id": "odb",
          "label": "Database edition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--odb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the lineage directory and local marker suffix for the database edition.\nValue: An edition string. The release documents odb10, odb12 and odb12.2. Choose the edition matching the prepared lineage.\nIf omitted: Use odb12.\nConditions: ODB10 reads four length-cutoff columns. ODB12 and ODB12.2 read three. ODB12.2 evaluates the full target protein length. The other editions evaluate the matched HMM length. When a marker has no length cutoff, the threshold is 80% of model length.\nExample: Use odb10 with toy_odb10, odb12 with toy_odb12, or odb12.2 with toy_odb12.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--odb"
          }
        },
        {
          "id": "specified_contigs",
          "label": "Contigs to assess",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--specified_contigs",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Restrict eligible alignments to the selected contig identifiers.\nValue: One or more separate contig names from the alignment.\nIf omitted: Consider all contigs.\nConditions: With reliable hits, a selection matching no observed contig raises an error. The marker denominator can still include other markers.\nExample: Use [\"chr1\", \"unused\"] with an alignment containing chr1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--specified_contigs"
          }
        },
        {
          "id": "outs",
          "label": "Alignment score fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--outs"
          },
          "doc": "Purpose: Pass the secondary-alignment score ratio to miniprot.\nValue: A real number relative to the best score.\nIf omitted: Pass 0.95.\nConditions: The run help displays [0.99]. Its actual parser default is 0.95, which also appears in the native invocation.\nExample: Use 0.8 to supply an explicit ratio.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outs"
          }
        },
        {
          "id": "miniprot_execute_path",
          "label": "miniprot location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--miniprot_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the executable Compleasm invokes for this stage.\nValue: One executable path within the backend runtime.\nIf omitted: Search for the program in the locations checked by the release.\nConditions: The dependency must be executable within the backend. Use a path without whitespace.\nExample: Use /opt/conda/bin/miniprot in the fixed image.",
          "taffish:cli": {
            "origin": "local",
            "long": "--miniprot_execute_path"
          }
        },
        {
          "id": "hmmsearch_execute_path",
          "label": "hmmsearch location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--hmmsearch_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the executable Compleasm invokes for this stage.\nValue: One executable path within the backend runtime.\nIf omitted: Search for the program in the locations checked by the release.\nConditions: The dependency must be executable within the backend. Use a path without whitespace.\nExample: Use /opt/conda/bin/hmmsearch in the fixed image.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmsearch_execute_path"
          }
        },
        {
          "id": "autolineage",
          "label": "Automatic lineage selection",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--autolineage"
          },
          "doc": "Purpose: Start with eukaryota, run placement and continue with the selected lineage when needed.\nValue: A switch taking no value.\nIf omitted: Use the explicit -l lineage.\nConditions: Needs matching placement data, SEPP, eukaryota and possible descendants. The cache must be writable for placement preparation.\nExample: Enable --autolineage for an assembly when the required resources are available.",
          "taffish:cli": {
            "origin": "local",
            "long": "--autolineage"
          }
        },
        {
          "id": "retrocopy",
          "label": "Report retrocopies separately",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--retrocopy"
          },
          "doc": "Purpose: Show a separate R category for classified retrocopies in the assembly result.\nValue: A switch taking no value.\nIf omitted: Include retrocopies with duplicates in the summary.\nConditions: Only the assembly classification path has this category.\nExample: Enable --retrocopy when scoring chr1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--retrocopy"
          }
        },
        {
          "id": "sepp_execute_path",
          "label": "run_sepp.py location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--sepp_execute_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the executable Compleasm invokes for this stage.\nValue: One executable path within the backend runtime.\nIf omitted: Search for the program in the locations checked by the release.\nConditions: The dependency must be executable. SEPP is checked when automatic placement is requested.\nExample: Use /opt/conda/bin/run_sepp.py in the fixed image.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sepp_execute_path"
          }
        },
        {
          "id": "min_diff",
          "label": "Candidate separation",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--min_diff"
          },
          "doc": "Purpose: Set the relative separation used to compare the best and competing records.\nValue: A real number expressed as a fraction.\nIf omitted: The CLI uses 0.2.\nConditions: The comparison applies during assembly hit classification.\nExample: Use 0.1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_diff"
          }
        },
        {
          "id": "min_identity",
          "label": "Identity compatibility parameter",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--min_identity"
          },
          "doc": "Purpose: Accept an identity threshold supplied by an existing invocation.\nValue: A real number expressed as a fraction.\nIf omitted: The CLI uses 0.4.\nConditions: The active marker classifier sets its internal identity argument to zero. The identity filter in the helper is commented out.\nExample: Use 0.99.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_identity"
          }
        },
        {
          "id": "min_length_percent",
          "label": "Length fraction compatibility parameter",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--min_length_percent"
          },
          "doc": "Purpose: Pass the CLI's nominal minimum fraction of protein length.\nValue: A real number expressed as a fraction.\nIf omitted: The CLI uses 0.6.\nConditions: The parser stores this value. The active classification uses the ODB edition and the lineage length cutoff when available. The fallback threshold is 0.8 times model length.\nExample: Use 0.99.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length_percent"
          }
        },
        {
          "id": "min_complete",
          "label": "Completeness compatibility parameter",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--min_complete"
          },
          "doc": "Purpose: Supply the nominal complete-gene threshold accepted by the parser.\nValue: A real number expressed as a fraction.\nIf omitted: The CLI uses 0.9.\nConditions: The executed classification path passes a local zero and uses by_length=True. This release does not emit a deprecation warning for an explicit value.\nExample: Use 0.91.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_complete"
          }
        },
        {
          "id": "min_rise",
          "label": "Length advantage for competing hits",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 57,
            "prefix": "--min_rise"
          },
          "doc": "Purpose: Set the extra relative length needed for a competing classification to take precedence.\nValue: A real number expressed as a fraction.\nIf omitted: The CLI uses 0.5.\nConditions: The value affects competing categories in assembly classification.\nExample: Use 0.7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_rise"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Primary result files",
          "doc": "Inspect summary.txt in the output root and the selected lineage's full_table.tsv, BUSCO-format table, detected genes, marker proteins and miniprot alignment. N counts distinct alignment marker identifiers also present in the score cutoffs. It can differ from the dataset metadata count.",
          "outputBinding": {
            "glob": [
              "*/summary.txt",
              "*/*/full_table.tsv",
              "*/*/full_table_busco_format.tsv",
              "*/*/detected_genes.gff",
              "*/*/gene_marker.fasta",
              "*/*/miniprot_output.gff",
              "*/*/translated_protein.fasta"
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
          "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects the named primary files when the result directory is one job-relative path component. Retrieve other intermediates, absolute destinations and deeper paths from the chosen output directory."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md"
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
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "lineage"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "needs-assembly-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "assembly_path"
              }
            },
            "doc": "Supply the assembly_path required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          },
          {
            "key": "needs-output-dir",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "output_dir"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "output_dir"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Supply the output_dir required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          },
          {
            "key": "lineage-selection",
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
                        "input": "lineage"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "lineage"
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
                        "input": "autolineage"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "autolineage"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Select a named lineage or request automatic placement.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
          },
          {
            "key": "contig-names",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "specified_contigs"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "Supply at least one contig name when this option is present.",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "specified_contigs"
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
            "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "lineage"
              },
              {
                "input": "library_location"
              },
              {
                "input": "odb"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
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
                "doc": "Print the native option grammar to stdout. No data inputs are needed.",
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
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/run-help",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "manual",
            "label": "Assess an assembly against a named lineage",
            "doc": "Supply a genome, a writable backend-visible cache and access to the public file_versions.tsv.hash. This release requests the hash even for a complete local cache. Read results/summary.txt and results/toy_odb12/full_table.tsv. With no network, an existing translated GFF can be read directly by analyze.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "assembly_path"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "library_location"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "odb"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "assembly_path"
              },
              {
                "input": "lineage"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "library_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a genome, a writable backend-visible cache and access to the public file_versions.tsv.hash. This release requests the hash even for a complete local cache. Read results/summary.txt and results/toy_odb12/full_table.tsv. With no network, an existing translated GFF can be read directly by analyze.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  }
                ]
              },
              {
                "key": "adjust",
                "doc": "Limit the assembly comparison to selected contigs, request a separate R category and set the alignment ratio and classification options.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "specified_contigs"
                    },
                    "value": [
                      "chr1",
                      "unused"
                    ]
                  },
                  {
                    "ref": {
                      "input": "retrocopy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "min_diff"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "min_identity"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_length_percent"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "min_complete"
                    },
                    "value": 0.91
                  },
                  {
                    "ref": {
                      "input": "min_rise"
                    },
                    "value": 0.7
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12"
                  },
                  {
                    "ref": {
                      "input": "outs"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "miniprot_execute_path"
                    },
                    "value": "/opt/conda/bin/miniprot"
                  },
                  {
                    "ref": {
                      "input": "hmmsearch_execute_path"
                    },
                    "value": "/opt/conda/bin/hmmsearch"
                  }
                ]
              },
              {
                "key": "dotted",
                "doc": "Use the pre-mounted toy_odb12.2 resources and inspect results/toy_odb12.2/full_table.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb12.2"
                  }
                ]
              },
              {
                "key": "odb10",
                "doc": "Assess the assembly using the full-ID ODB10 profiles and four-column length cutoffs under /lineage-cache.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "odb"
                    },
                    "value": "odb10"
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
                      "op": "defined",
                      "ref": {
                        "input": "assembly_path"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "lineage"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "lineage"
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
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
                          },
                          "value": ""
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
                              "input": "autolineage"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "autolineage"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/run",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          },
          {
            "key": "automatic",
            "label": "Infer the lineage and assess the assembly",
            "doc": "Provide an assembly, a reachable catalog checksum and a writable /lineage-cache containing eukaryota, placement resources and possible descendant lineages. Compleasm first evaluates eukaryota and uses SEPP for placement. Read auto-results/summary.txt and per-lineage results. A missing placement tree can leave the first-stage summary before failure.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "library_location"
              },
              {
                "input": "sepp_execute_path"
              },
              {
                "input": "help"
              },
              {
                "input": "threads"
              },
              {
                "input": "lineage"
              },
              {
                "input": "odb"
              },
              {
                "input": "specified_contigs"
              },
              {
                "input": "outs"
              },
              {
                "input": "miniprot_execute_path"
              },
              {
                "input": "hmmsearch_execute_path"
              },
              {
                "input": "retrocopy"
              },
              {
                "input": "min_diff"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_length_percent"
              },
              {
                "input": "min_complete"
              },
              {
                "input": "min_rise"
              }
            ],
            "common": [
              {
                "input": "assembly_path"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "autolineage"
              },
              {
                "input": "library_location"
              },
              {
                "input": "sepp_execute_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide an assembly, a reachable catalog checksum and a writable /lineage-cache containing eukaryota, placement resources and possible descendant lineages. Compleasm first evaluates eukaryota and uses SEPP for placement. Read auto-results/summary.txt and per-lineage results. A missing placement tree can leave the first-stage summary before failure.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "auto-results"
                  },
                  {
                    "ref": {
                      "input": "autolineage"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "library_location"
                    },
                    "value": "/lineage-cache"
                  },
                  {
                    "ref": {
                      "input": "sepp_execute_path"
                    },
                    "value": "/opt/conda/bin/run_sepp.py"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-automatic",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assembly_path"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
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
                            "input": "autolineage"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "autolineage"
                          },
                          "value": true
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
                  "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/run-missing-placement",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for help, listed lineages, progress or the mode-specific summary.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for parser errors, native diagnostics or exceptions from missing dependencies, inputs and resources.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "reports",
            "label": "Read the result files",
            "doc": "Inspect summary.txt in the output root and the selected lineage's full_table.tsv, BUSCO-format table, detected genes, marker proteins and miniprot alignment. N counts distinct alignment marker identifiers also present in the score cutoffs. It can differ from the dataset metadata count.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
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
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Read the native version",
      "doc": "Print compleasm 0.2.9 on stdout. The native parser accepts -v and --version.",
      "baseCommand": [
        "taf-compleasm",
        "compleasm",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print compleasm 0.2.9 on stdout. The native parser accepts -v and --version.",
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
          "doc": "Print compleasm 0.2.9 on stdout. The native parser accepts -v and --version."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A version check needs no data."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the native version",
            "doc": "Print compleasm 0.2.9 on stdout. The native parser accepts -v and --version.",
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
                "doc": "Print compleasm 0.2.9 on stdout. The native parser accepts -v and --version.",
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
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/native-version",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print compleasm 0.2.9 on stdout. The native parser accepts -v and --version.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A version check needs no data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/source/upstream/compleasm.py",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/image-01/parser.json",
              "../../../../../../logs/bio/tools/compleasm/0.2.9-r1/rev-1/native-01/result.json"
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
