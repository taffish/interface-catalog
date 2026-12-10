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
  "taffish:entryBasis": "The fixed tag owns taf-cooltools and the installed 0.7.1 entry point cooltools.cli:cli. All 19 installed public Click nodes were checked with their real help. Three host operations and the native version query are identified separately. The imported command tree excludes the source-only logbin_expected module. Cooler and Python are dependencies. When a CWL runner stages Files outside the directories mounted by the launcher, make both the staging paths and their source targets visible to the backend. The checked Docker jobs mounted both private directories read-only. Literal matrix or track locations require matching backend paths. Only the named working copy may be modified with coverage --store.",
  "taffish:app": {
    "repository": "https://github.com/taffish/cooltools",
    "name": "cooltools",
    "version": "0.7.1-r2",
    "command": "taf-cooltools"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a package operation",
      "doc": "Read the host's packaging manual on stdout. --help/-h and --version/-v refer to the wrapper. To send a subcommand to the native CLI, use taf-cooltools cooltools followed by the subcommand. A bare non-option word selects an executable in command mode.",
      "baseCommand": [
        "taf-cooltools",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the host's packaging manual on stdout. --help/-h and --version/-v refer to the wrapper. To send a subcommand to the native CLI, use taf-cooltools cooltools followed by the subcommand. A bare non-option word selects an executable in command mode.",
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
          "doc": "Read the host's packaging manual on stdout. --help/-h and --version/-v refer to the wrapper. To send a subcommand to the native CLI, use taf-cooltools cooltools followed by the subcommand. A bare non-option word selects an executable in command mode."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status for launcher or native errors."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#cooltools",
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
            "label": "Choose a package operation",
            "doc": "Read the host's packaging manual on stdout. --help/-h and --version/-v refer to the wrapper. To send a subcommand to the native CLI, use taf-cooltools cooltools followed by the subcommand. A bare non-option word selects an executable in command mode.",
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
                "doc": "Read the host's packaging manual on stdout. --help/-h and --version/-v refer to the wrapper. To send a subcommand to the native CLI, use taf-cooltools cooltools followed by the subcommand. A bare non-option word selects an executable in command mode.",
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
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/host-01/help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the host's packaging manual on stdout. --help/-h and --version/-v refer to the wrapper. To send a subcommand to the native CLI, use taf-cooltools cooltools followed by the subcommand. A bare non-option word selects an executable in command mode.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status for launcher or native errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "label": "Identify the packaged release",
      "doc": "Print the wrapper identity, packaging version 0.7.1-r2 and repository. -v is the host short form. This query does not open a matrix.",
      "baseCommand": [
        "taf-cooltools",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the wrapper identity, packaging version 0.7.1-r2 and repository. -v is the host short form. This query does not open a matrix.",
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
          "doc": "Print the wrapper identity, packaging version 0.7.1-r2 and repository. -v is the host short form. This query does not open a matrix."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status for launcher or native errors."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
            "label": "Identify the packaged release",
            "doc": "Print the wrapper identity, packaging version 0.7.1-r2 and repository. -v is the host short form. This query does not open a matrix.",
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
                "doc": "Print the wrapper identity, packaging version 0.7.1-r2 and repository. -v is the host short form. This query does not open a matrix.",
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
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/host-01/version",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the wrapper identity, packaging version 0.7.1-r2 and repository. -v is the host short form. This query does not open a matrix.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status for launcher or native errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "label": "Preview the generated invocation",
      "doc": "Print the generated shell for the default tool. To inspect a particular call manually, append its native words after --compile. The preview does not execute the calculation.",
      "baseCommand": [
        "taf-cooltools",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the generated shell for the default tool. To inspect a particular call manually, append its native words after --compile. The preview does not execute the calculation.",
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
          "doc": "Print the generated shell for the default tool. To inspect a particular call manually, append its native words after --compile. The preview does not execute the calculation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status for launcher or native errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The arbitrary optional compile tail is documented for manual use."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
            "label": "Preview the generated invocation",
            "doc": "Print the generated shell for the default tool. To inspect a particular call manually, append its native words after --compile. The preview does not execute the calculation.",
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
                "doc": "Print the generated shell for the default tool. To inspect a particular call manually, append its native words after --compile. The preview does not execute the calculation.",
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
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/host-01/compile",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the generated shell for the default tool. To inspect a particular call manually, append its native words after --compile. The preview does not execute the calculation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status for launcher or native errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The arbitrary optional compile tail is documented for manual use."
        }
      }
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Identify the native toolkit",
      "doc": "Print the upstream version 0.7.1 on stdout. The native alias is -V, distinct from the wrapper's lowercase -v. The forwarded default form is taf-cooltools -- --version.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the upstream version 0.7.1 on stdout. The native alias is -V, distinct from the wrapper's lowercase -v. The forwarded default form is taf-cooltools -- --version.",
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
          "doc": "Print the upstream version 0.7.1 on stdout. The native alias is -V, distinct from the wrapper's lowercase -v. The forwarded default form is taf-cooltools -- --version."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status for launcher or native errors."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
            "label": "Identify the native toolkit",
            "doc": "Print the upstream version 0.7.1 on stdout. The native alias is -V, distinct from the wrapper's lowercase -v. The forwarded default form is taf-cooltools -- --version.",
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
                "doc": "Print the upstream version 0.7.1 on stdout. The native alias is -V, distinct from the wrapper's lowercase -v. The forwarded default form is taf-cooltools -- --version.",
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
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-version",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the upstream version 0.7.1 on stdout. The native alias is -V, distinct from the wrapper's lowercase -v. The forwarded default form is taf-cooltools -- --version.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status for launcher or native errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "id": "#cooltools",
      "class": "CommandLineTool",
      "label": "Choose a contact-map operation",
      "doc": "Use coverage or expected for counts, insulation or dots for local signal, eigs and saddle for components, pileup or virtual4c for chosen features, or genome for bin utilities. Root --verbose/-v is a no-op in 0.7.1; --debug/-d installs an interactive exception hook before a subcommand. With no arguments the root prints usage and exits zero.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Use coverage or expected for counts, insulation or dots for local signal, eigs and saddle for components, pileup or virtual4c for chosen features, or genome for bin utilities. Root --verbose/-v is a no-op in 0.7.1; --debug/-d installs an interactive exception hook before a subcommand. With no arguments the root prints usage and exits zero.",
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
          "doc": "Use coverage or expected for counts, insulation or dots for local signal, eigs and saddle for components, pileup or virtual4c for chosen features, or genome for bin utilities. Root --verbose/-v is a no-op in 0.7.1; --debug/-d installs an interactive exception hook before a subcommand. With no arguments the root prints usage and exits zero."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status for launcher or native errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The global debug and verbosity switches before a subcommand are documented for manual use."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#coverage",
            "#dots",
            "#eigs-cis",
            "#eigs-trans",
            "#expected-cis",
            "#expected-trans",
            "#genome",
            "#insulation",
            "#pileup",
            "#random-sample",
            "#rearrange",
            "#saddle",
            "#virtual4c",
            "#native-version"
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
            "label": "Choose a contact-map operation",
            "doc": "Use coverage or expected for counts, insulation or dots for local signal, eigs and saddle for components, pileup or virtual4c for chosen features, or genome for bin utilities. Root --verbose/-v is a no-op in 0.7.1; --debug/-d installs an interactive exception hook before a subcommand. With no arguments the root prints usage and exits zero.",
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
                "doc": "Use coverage or expected for counts, insulation or dots for local signal, eigs and saddle for components, pileup or virtual4c for chosen features, or genome for bin utilities. Root --verbose/-v is a no-op in 0.7.1; --debug/-d installs an interactive exception hook before a subcommand. With no arguments the root prints usage and exits zero.",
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
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Use coverage or expected for counts, insulation or dots for local signal, eigs and saddle for components, pileup or virtual4c for chosen features, or genome for bin utilities. Root --verbose/-v is a no-op in 0.7.1; --debug/-d installs an interactive exception hook before a subcommand. With no arguments the root prints usage and exits zero.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status for launcher or native errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The global debug and verbosity switches before a subcommand are documented for manual use."
        }
      }
    },
    {
      "id": "#genome",
      "class": "CommandLineTool",
      "label": "Choose a genome table utility",
      "doc": "Choose binnify for intervals, gc for per-bin base content, fetch-chromsizes for a packaged assembly, genecov for alignment overlaps from UCSC, or digest for fragment coordinates. The digest dependency is absent in this image. No data is needed to browse this menu.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "genome",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Choose binnify for intervals, gc for per-bin base content, fetch-chromsizes for a packaged assembly, genecov for alignment overlaps from UCSC, or digest for fragment coordinates. The digest dependency is absent in this image. No data is needed to browse this menu.",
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
          "doc": "Choose binnify for intervals, gc for per-bin base content, fetch-chromsizes for a packaged assembly, genecov for alignment overlaps from UCSC, or digest for fragment coordinates. The digest dependency is absent in this image. No data is needed to browse this menu."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status for launcher or native errors."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#genome-binnify",
            "#genome-digest",
            "#genome-fetch-chromsizes",
            "#genome-gc",
            "#genome-genecov"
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
            "label": "Choose a genome table utility",
            "doc": "Choose binnify for intervals, gc for per-bin base content, fetch-chromsizes for a packaged assembly, genecov for alignment overlaps from UCSC, or digest for fragment coordinates. The digest dependency is absent in this image. No data is needed to browse this menu.",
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
                "doc": "Choose binnify for intervals, gc for per-bin base content, fetch-chromsizes for a packaged assembly, genecov for alignment overlaps from UCSC, or digest for fragment coordinates. The digest dependency is absent in this image. No data is needed to browse this menu.",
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
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Choose binnify for intervals, gc for per-bin base content, fetch-chromsizes for a packaged assembly, genecov for alignment overlaps from UCSC, or digest for fragment coordinates. The digest dependency is absent in this image. No data is needed to browse this menu.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status for launcher or native errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "id": "#coverage",
      "class": "CommandLineTool",
      "label": "coverage: Count contact ends per bin",
      "doc": "Supply an unbalanced root .cool and an explicit number of excluded diagonals. For this example retain diagonal zero. The TSV on stdout or at --output lists each bin and its cis and total coverage. A diagonal contact contributes both ends to the same bin.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "coverage"
      ],
      "inputs": [
        {
          "id": "cool_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the stored bins and upper-triangular pixel counts for this calculation.\nValue: A staged root Cooler HDF5 File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Use the alternate literal URI for a named group. The input must have the grid and weights required by the chosen calculation.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "output",
          "label": "Output table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -490,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save the tabular result at a chosen location.\nValue: One writable output filename relative to the job directory or available to the backend.\nIf omitted: Print the table to stdout.\nConditions: A file at that path may be replaced. A successful TSV can precede failure of an optional later export. Accepted spellings: --output, -o.\nExample: result.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "ignore_diags",
          "label": "Excluded diagonals",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -480,
            "prefix": "--ignore-diags"
          },
          "doc": "Purpose: Exclude pixels nearest the main diagonal from the calculation.\nValue: Integer number of bin diagonals. Zero retains the main diagonal. One removes it.\nIf omitted: Read ignore_diags from bins/weight.\nConditions: If omitted the implementation reads bins/weight's ignore_diags attribute, even when counting raw or using another column. Supply this value for an unbalanced matrix.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-diags"
          }
        },
        {
          "id": "store",
          "label": "Write coverage to the input",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -470,
            "prefix": "--store"
          },
          "doc": "Purpose: Create or replace per-bin coverage columns in the source HDF5 collection and, for raw coverage, save its cis total.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Use a writable copy through the matrix path field. Named TSV output and storage can be requested together.\nExample: Enable --store on /work-copy/coverage-copy.cool.",
          "taffish:cli": {
            "origin": "local",
            "long": "--store"
          }
        },
        {
          "id": "chunksize",
          "label": "Pixel records per chunk",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -460,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Set the amount of sparse matrix data processed in a block.\nValue: Positive integer number of pixel records.\nIf omitted: The installed native parser uses 10000000.0.\nConditions: Larger chunks increase peak working space. This setting does not change the bin width.\nExample: 3000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize"
          }
        },
        {
          "id": "bigwig",
          "label": "Additional bigWig track",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--bigwig"
          },
          "doc": "Purpose: Request binary signal-track export after the main results have been calculated.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: The fixed image lacks bedGraphToBigWig. The request can leave the completed main table alongside a nonzero exit. See the output description for this operation.\nExample: Enable --bigwig with a named output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bigwig"
          }
        },
        {
          "id": "clr_weight_name",
          "label": "Balancing column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -440,
            "prefix": "--clr_weight_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the per-bin balancing multipliers used for this calculation.\nValue: A case-sensitive name in the input HDF5 bins table.\nIf omitted: Calculate raw coverage from pixels/count.\nConditions: Omit for raw coverage. If supplied, the column must exist; even an empty name differs from omission for this command.\nExample: weight",
          "taffish:cli": {
            "origin": "local",
            "long": "--clr_weight_name"
          }
        },
        {
          "id": "nproc",
          "label": "Worker processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -430,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Split supported parts of this calculation across worker processes.\nValue: Integer worker count. A value of 1 uses serial processing.\nIf omitted: The installed native parser uses 1.\nConditions: Choose a count supported by the runtime. Exact random sampling loads the whole pixel table irrespective of chunk settings. Accepted spellings: -p, --nproc.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -420,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. TSV on stdout or at --output lists raw or named cis/total bin coverage. With --store inspect the input bins/cov_* datasets and raw cis group attribute. A requested bigWig needs an external converter absent here.",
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
          "label": "Job output files",
          "doc": "TSV on stdout or at --output lists raw or named cis/total bin coverage. With --store inspect the input bins/cov_* datasets and raw cis group attribute. A requested bigWig needs an external converter absent here.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.bw"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. TSV on stdout or at --output lists raw or named cis/total bin coverage. With --store inspect the input bins/cov_* datasets and raw cis group attribute. A requested bigWig needs an external converter absent here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "output"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "store"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "nproc"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "store-on-writable-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "matrix_location"
              }
            },
            "doc": "Select a writable live copy for storing coverage.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
                        "input": "store"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "store"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "nonempty-weight-name",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "clr_weight_name"
                },
                "value": ""
              }
            },
            "doc": "Omit the weight for raw coverage or choose an existing nonempty column.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
                    "input": "clr_weight_name"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "output"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "store"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "nproc"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-coverage-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "raw",
            "label": "Count contact ends per bin",
            "doc": "Supply an unbalanced root .cool and an explicit number of excluded diagonals. For this example retain diagonal zero. The TSV on stdout or at --output lists each bin and its cis and total coverage. A diagonal contact contributes both ends to the same bin.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ignore_diags"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "output"
              },
              {
                "input": "store"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "nproc"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "ignore_diags"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply an unbalanced root .cool and an explicit number of excluded diagonals. For this example retain diagonal zero. The TSV on stdout or at --output lists each bin and its cis and total coverage. A diagonal contact contributes both ends to the same bin.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.cool"
                    }
                  }
                ]
              },
              {
                "key": "raw-named",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded raw named run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "raw-ends.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-raw",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "clr_weight_name"
                        }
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
                              "input": "store"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "store"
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/coverage-raw",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/raw-named",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "store",
            "label": "Store raw coverage in a writable matrix",
            "doc": "Use a disposable writable matrix path. --store replaces the named coverage columns in its bins table and writes the raw cis total as the group attribute cis. The example also writes covered.tsv. Keep the source copy for comparison.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "store"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "output"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "nproc"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "store"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "output"
              },
              {
                "input": "matrix_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a disposable writable matrix path. --store replaces the named coverage columns in its bins table and writes the raw cis total as the group attribute cis. The example also writes covered.tsv. Keep the source copy for comparison.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "store"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "covered.tsv"
                  },
                  {
                    "ref": {
                      "input": "matrix_location"
                    },
                    "value": "/work-copy/coverage-copy.cool"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-store",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "store"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "store"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix_location"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "clr_weight_name"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/coverage-store",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "weighted-store",
            "label": "Store weighted coverage in a writable matrix",
            "doc": "Use a writable copy with an existing weight column. The example replaces cov_cis_alternate and cov_tot_alternate with floating-point bin totals and writes stored-weight.tsv. Weighted storage does not set the raw cis count attribute.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "store"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "output"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "nproc"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "store"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "output"
              },
              {
                "input": "matrix_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a writable copy with an existing weight column. The example replaces cov_cis_alternate and cov_tot_alternate with floating-point bin totals and writes stored-weight.tsv. Weighted storage does not set the raw cis count attribute.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "store"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "alternate"
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "stored-weight.tsv"
                  },
                  {
                    "ref": {
                      "input": "matrix_location"
                    },
                    "value": "/work-copy/weighted-copy.cool"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-weighted-store",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "store"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "store"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix_location"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clr_weight_name"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/weighted-store",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "weighted",
            "label": "Calculate weighted coverage",
            "doc": "Give a named weight column. Read the TSV on stdout or supply an output filename. Each stored contact contributes count times both endpoint weights. Compare the output columns with pixels/count and bins/alternate in the same matrix.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "store"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "nproc"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a named weight column. Read the TSV on stdout or supply an output filename. Each stored contact contributes count times both endpoint weights. Compare the output columns with pixels/count and bins/alternate in the same matrix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "alternate"
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "weighted.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              },
              {
                "key": "coverage-controls",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded coverage controls run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "alternate"
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "chunksize"
                    },
                    "value": 3000
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "alt-cov.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              },
              {
                "key": "weight-stdout",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded weight stdout run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "alternate"
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-weighted",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clr_weight_name"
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
                              "input": "store"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "store"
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/coverage-weight",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/native-extra-01/coverage-controls",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/weight-stdout",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "bigwig",
            "label": "Request additional coverage tracks",
            "doc": "Give the table filename and request the two bigWig tracks. In this packaging release the table is written first, then the missing bedGraphToBigWig executable stops conversion. Inspect the TSV and stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bigwig"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "store"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "nproc"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bigwig"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the table filename and request the two bigWig tracks. In this packaging release the table is written first, then the missing bedGraphToBigWig executable stops conversion. Inspect the TSV and stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bigwig"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "big.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bigwig",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "bigwig"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "bigwig"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/coverage-bigwig",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. TSV on stdout or at --output lists raw or named cis/total bin coverage. With --store inspect the input bins/cov_* datasets and raw cis group attribute. A requested bigWig needs an external converter absent here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "TSV on stdout or at --output lists raw or named cis/total bin coverage. With --store inspect the input bins/cov_* datasets and raw cis group attribute. A requested bigWig needs an external converter absent here.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "id": "#dots",
      "class": "CommandLineTool",
      "label": "dots: Call enriched pixels without clustering",
      "doc": "Provide a balanced map at a supported resolution and a matching cis expected table. A zero clustering radius returns enriched pixels and each kernel's expected value and q-value. The fixture's marked pixel has raw count 230.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "dots"
      ],
      "inputs": [
        {
          "id": "cool_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the stored bins and upper-triangular pixel counts for this calculation.\nValue: A staged root Cooler HDF5 File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Use the alternate literal URI for a named group. The input must have the grid and weights required by the chosen calculation.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "expected_path",
          "label": "Expected signal table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the reference expectation used to normalize or score contact pixels.\nValue: A staged headered expected TSV with its default balanced.avg column.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Match matrix resolution, contact type, and view region names. For a different signal column supply the selector instead.\nExample: cis.tsv"
        },
        {
          "id": "expected_selector",
          "label": "Expected table and column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 21,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read a specific named expectation from a backend-visible TSV.\nValue: One path::column-name string.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The named numeric column must be present and compatible with the requested contact type.\nExample: /fixtures/cis.tsv::balanced.avg"
        },
        {
          "id": "view",
          "label": "Analysis regions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -480,
            "prefix": "--view",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the regions and their order for the calculation.\nValue: A three- or four-column BED File: chrom, zero-based start, exclusive end and optional name.\nIf omitted: Use the full chromosomes from the selected input matrix.\nConditions: Use a valid sorted view compatible with the matrix. Region names must also match any expected table. --regions is a deprecated spelling where the parser lists it. Accepted spellings: --view, --regions.\nExample: view.bed",
          "taffish:cli": {
            "origin": "local",
            "long": "--view"
          }
        },
        {
          "id": "clr_weight_name",
          "label": "Balancing column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -470,
            "prefix": "--clr-weight-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the per-bin balancing multipliers used for this calculation.\nValue: A case-sensitive name in the input HDF5 bins table.\nIf omitted: The installed native parser uses weight.\nConditions: Use a valid balancing column for this operation. The demonstrated inputs have finite per-bin weights.\nExample: weight",
          "taffish:cli": {
            "origin": "local",
            "long": "--clr-weight-name"
          }
        },
        {
          "id": "nproc",
          "label": "Worker processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -460,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Split supported parts of this calculation across worker processes.\nValue: Integer worker count. A value of 1 uses serial processing.\nIf omitted: The installed native parser uses 1.\nConditions: Choose a count supported by the runtime. Exact random sampling loads the whole pixel table irrespective of chunk settings. Accepted spellings: -p, --nproc.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "max_loci_separation",
          "label": "Maximum separation of candidate pixels",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--max-loci-separation"
          },
          "doc": "Purpose: Limit how far apart two loci may be for a cis dot call.\nValue: Integer distance in base pairs.\nIf omitted: The installed native parser uses 2000000.\nConditions: The runner converts base-pair distances to bins using the matrix resolution.\nExample: 250000",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-loci-separation"
          }
        },
        {
          "id": "max_nans_tolerated",
          "label": "Missing pixels per kernel",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -440,
            "prefix": "--max-nans-tolerated"
          },
          "doc": "Purpose: Bound the missing values tolerated in a local background kernel footprint.\nValue: Integer number of missing pixels.\nIf omitted: The installed native parser uses 1.\nConditions: The selected kernel footprint depends on matrix resolution. A permissive limit can retain padding pixels.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-nans-tolerated"
          }
        },
        {
          "id": "tile_size",
          "label": "Tile width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -430,
            "prefix": "--tile-size"
          },
          "doc": "Purpose: Divide chromosome regions into processing tiles for local enrichment.\nValue: Integer width in base pairs.\nIf omitted: The installed native parser uses 6000000.\nConditions: Use a tile large enough for the local filters at the matrix resolution.\nExample: 300000",
          "taffish:cli": {
            "origin": "local",
            "long": "--tile-size"
          }
        },
        {
          "id": "num_lambda_bins",
          "label": "Expected-count bins",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -420,
            "prefix": "--num-lambda-bins"
          },
          "doc": "Purpose: Bin locally adjusted expected values for multiple testing.\nValue: Integer number of bins from 40 through 50 in the release implementation.\nIf omitted: The installed native parser uses 45.\nConditions: A value of 39 fails before the requested result is created.\nExample: 42",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-lambda-bins"
          }
        },
        {
          "id": "fdr",
          "label": "False discovery rate",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -410,
            "prefix": "--fdr"
          },
          "doc": "Purpose: Set the multiple-testing cutoff for locally enriched pixels.\nValue: Numeric target FDR, for example 0.04.\nIf omitted: The installed native parser uses 0.02.\nConditions: Inspect kernel-specific q-values alongside the raw count and local expected values.\nExample: 0.04",
          "taffish:cli": {
            "origin": "local",
            "long": "--fdr"
          }
        },
        {
          "id": "clustering_radius",
          "label": "Dot clustering radius",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -400,
            "prefix": "--clustering-radius"
          },
          "doc": "Purpose: Cluster nearby enriched pixels and report a representative per cluster.\nValue: Integer radius in bp. Zero disables clustering.\nIf omitted: The installed native parser uses 39000.\nConditions: With zero, per-pixel output has no cluster label or size. A nonzero radius uses the clustering branch.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--clustering-radius"
          }
        },
        {
          "id": "verbose",
          "label": "Progress detail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -390,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Accept the CLI's verbosity flag. The 0.7.1 callback does not forward it to the dot finder.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Kernel and tile logging may already appear on stderr. Accepted spellings: -v, --verbose.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "output",
          "label": "Output table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -380,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save the tabular result at a chosen location.\nValue: One writable output filename relative to the job directory or available to the backend.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: A file at that path may be replaced. A successful TSV can precede failure of an optional later export. Accepted spellings: -o, --output.\nExample: result.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -370,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The required TSV is BEDPE-like. Inspect count, each kernel's local expected and q-value. Clustering adds coordinates, c_label and c_size. A count is the raw stored pixel value, not the number of cluster members.",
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
          "label": "Job output files",
          "doc": "The required TSV is BEDPE-like. Inspect count, each kernel's local expected and q-value. Clustering adds coordinates, c_label and c_size. A count is the raw stored pixel value, not the number of cluster members.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.bedpe"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The required TSV is BEDPE-like. Inspect count, each kernel's local expected and q-value. Clustering adds coordinates, c_label and c_size. A count is the raw stored pixel value, not the number of cluster members."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "expected_path"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "view"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "nproc"
              },
              {
                "input": "max_loci_separation"
              },
              {
                "input": "max_nans_tolerated"
              },
              {
                "input": "tile_size"
              },
              {
                "input": "num_lambda_bins"
              },
              {
                "input": "fdr"
              },
              {
                "input": "clustering_radius"
              },
              {
                "input": "verbose"
              },
              {
                "input": "output"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "one-expected-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "expected_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "expected_selector"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-expected-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "expected_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "expected_selector"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-output",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "output"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "lambda-bins",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "num_lambda_bins"
                  },
                  "value": 40
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "num_lambda_bins"
                  },
                  "value": 50
                }
              ]
            },
            "doc": "This release accepts 40 through 50 expected-count bins.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
                    "input": "num_lambda_bins"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "expected_path"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "view"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "nproc"
              },
              {
                "input": "max_loci_separation"
              },
              {
                "input": "max_nans_tolerated"
              },
              {
                "input": "tile_size"
              },
              {
                "input": "num_lambda_bins"
              },
              {
                "input": "fdr"
              },
              {
                "input": "clustering_radius"
              },
              {
                "input": "verbose"
              },
              {
                "input": "output"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-dots-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "pixels",
            "label": "Call enriched pixels without clustering",
            "doc": "Provide a balanced map at a supported resolution and a matching cis expected table. A zero clustering radius returns enriched pixels and each kernel's expected value and q-value. The fixture's marked pixel has raw count 230.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "clustering_radius"
              },
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "expected_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "view"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "nproc"
              },
              {
                "input": "max_loci_separation"
              },
              {
                "input": "max_nans_tolerated"
              },
              {
                "input": "tile_size"
              },
              {
                "input": "num_lambda_bins"
              },
              {
                "input": "fdr"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "clustering_radius"
              },
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "expected_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a balanced map at a supported resolution and a matching cis expected table. A zero clustering radius returns enriched pixels and each kernel's expected value and q-value. The fixture's marked pixel has raw count 230.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clustering_radius"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "dots.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "cis.tsv"
                    }
                  }
                ]
              },
              {
                "key": "dots-controls",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded dots controls run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": {
                      "class": "File",
                      "location": "view.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "weight"
                  },
                  {
                    "ref": {
                      "input": "max_loci_separation"
                    },
                    "value": 250000
                  },
                  {
                    "ref": {
                      "input": "max_nans_tolerated"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "tile_size"
                    },
                    "value": 300000
                  },
                  {
                    "ref": {
                      "input": "num_lambda_bins"
                    },
                    "value": 42
                  },
                  {
                    "ref": {
                      "input": "clustering_radius"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "fdr"
                    },
                    "value": 0.04
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "control-dots.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_selector"
                    },
                    "value": "/fixtures/cis.tsv::balanced.avg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pixels",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "expected_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "expected_selector"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "clustering_radius"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "clustering_radius"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/dots",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/native-extra-01/dots-controls",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "cluster",
            "label": "Cluster nearby enriched pixels",
            "doc": "Give a balanced map and same-resolution cis expected table. With the default radius the named BEDPE-like TSV also reports cluster coordinates, label and size. Inspect the input raw count and kernel-specific q-values.",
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
                "input": "cool_path"
              },
              {
                "input": "expected_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "view"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "nproc"
              },
              {
                "input": "max_loci_separation"
              },
              {
                "input": "max_nans_tolerated"
              },
              {
                "input": "tile_size"
              },
              {
                "input": "num_lambda_bins"
              },
              {
                "input": "fdr"
              },
              {
                "input": "clustering_radius"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "expected_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a balanced map and same-resolution cis expected table. With the default radius the named BEDPE-like TSV also reports cluster coordinates, label and size. Inspect the input raw count and kernel-specific q-values.",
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
                    "value": "cluster.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "cis.tsv"
                    }
                  }
                ]
              },
              {
                "key": "cluster-radius",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded cluster radius run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clustering_radius"
                    },
                    "value": 20000
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "positive-radius.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "cis.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cluster",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "expected_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "expected_selector"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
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
                              "input": "clustering_radius"
                            }
                          }
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "clustering_radius"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/dots-cluster",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/cluster-radius",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The required TSV is BEDPE-like. Inspect count, each kernel's local expected and q-value. Clustering adds coordinates, c_label and c_size. A count is the raw stored pixel value, not the number of cluster members.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "The required TSV is BEDPE-like. Inspect count, each kernel's local expected and q-value. Clustering adds coordinates, c_label and c_size. A count is the raw stored pixel value, not the number of cluster members.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "id": "#eigs-cis",
      "class": "CommandLineTool",
      "label": "eigs-cis: Compute within-chromosome eigenvectors",
      "doc": "Use a balanced matrix and a prefix. Inspect prefix.cis.lam.txt for one row per region and prefix.cis.vecs.tsv for per-bin components. With no phasing track the component signs are arbitrary.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "eigs-cis"
      ],
      "inputs": [
        {
          "id": "cool_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the stored bins and upper-triangular pixel counts for this calculation.\nValue: A staged root Cooler HDF5 File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Use the alternate literal URI for a named group. The input must have the grid and weights required by the chosen calculation.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "phasing_track",
          "label": "Phasing track file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -490,
            "prefix": "--phasing-track",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Orient component signs using a signal defined on the matrix bins.\nValue: A staged tab-separated bedGraph-like File. The default value column is the fourth.\nIf omitted: Leave the components unoriented by an external track.\nConditions: Use matching chrom, start and end coordinates followed by numeric values. A header permits named-column selection through the literal selector.\nExample: track.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--phasing-track"
          }
        },
        {
          "id": "phasing_selector",
          "label": "Phasing track and column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -489,
            "prefix": "--phasing-track",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a particular signal column in a backend-visible phasing track.\nValue: One path::column-name or path::one-based-column-number string.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: A named column needs a header. Column zero is rejected. To use the ordinary fourth column, a staged phasing File is sufficient.\nExample: /fixtures/track.tsv::E1",
          "taffish:cli": {
            "origin": "local",
            "long": "--phasing-track"
          }
        },
        {
          "id": "view",
          "label": "Analysis regions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -480,
            "prefix": "--view",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the regions and their order for the calculation.\nValue: A three- or four-column BED File: chrom, zero-based start, exclusive end and optional name.\nIf omitted: Use the full chromosomes from the selected input matrix.\nConditions: Use a valid sorted view compatible with the matrix. Region names must also match any expected table. --regions is a deprecated spelling where the parser lists it. Accepted spellings: --view, --regions.\nExample: view.bed",
          "taffish:cli": {
            "origin": "local",
            "long": "--view"
          }
        },
        {
          "id": "n_eigs",
          "label": "Number of components",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -470,
            "prefix": "--n-eigs"
          },
          "doc": "Purpose: Set how many eigenvalues and per-bin component columns to write.\nValue: Positive integer number of components.\nIf omitted: The installed native parser uses 3.\nConditions: A region needs enough usable bins for the requested decomposition. Unphased vectors may change sign across runs.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--n-eigs"
          }
        },
        {
          "id": "clr_weight_name",
          "label": "Balancing column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -460,
            "prefix": "--clr-weight-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the per-bin balancing multipliers used for this calculation.\nValue: A case-sensitive name in the input HDF5 bins table.\nIf omitted: The installed native parser uses weight.\nConditions: Use a valid balancing column for this operation. The demonstrated inputs have finite per-bin weights.\nExample: weight",
          "taffish:cli": {
            "origin": "local",
            "long": "--clr-weight-name"
          }
        },
        {
          "id": "ignore_diags",
          "label": "Excluded diagonals",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--ignore-diags"
          },
          "doc": "Purpose: Exclude pixels nearest the main diagonal from the calculation.\nValue: Integer number of bin diagonals. Zero retains the main diagonal. One removes it.\nIf omitted: Read ignore_diags on the chosen balancing column. If the attribute is missing, use 2.\nConditions: Choose the diagonal mask explicitly to override the stored attribute or the fallback of 2.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-diags"
          }
        },
        {
          "id": "verbose",
          "label": "Progress detail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -440,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Request the command's extra progress or input-reading diagnostics where implemented.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Read stderr as well as the named result. This flag never selects or names an output. Accepted spellings: -v, --verbose.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "out_prefix",
          "label": "Result filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -430,
            "prefix": "--out-prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the base of the companion output filenames.\nValue: One writable path prefix without a required extension.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Writes prefix.cis.lam.txt and prefix.cis.vecs.tsv, with an optional .cis.bw request. Accepted spellings: -o, --out-prefix.\nExample: result",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-prefix",
            "short": "-o"
          }
        },
        {
          "id": "bigwig",
          "label": "Additional bigWig track",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -420,
            "prefix": "--bigwig"
          },
          "doc": "Purpose: Request binary signal-track export after the main results have been calculated.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: The fixed image lacks bedGraphToBigWig. The request can leave the completed main table alongside a nonzero exit. See the output description for this operation.\nExample: Enable --bigwig with a named output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bigwig"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -410,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The prefix produces .cis.vecs.tsv with per-bin E columns and .cis.lam.txt with regional eigenvalues. Track phasing orients the sign. Optional .cis.bw conversion fails after the two tables in this release.",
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
          "label": "Job output files",
          "doc": "The prefix produces .cis.vecs.tsv with per-bin E columns and .cis.lam.txt with regional eigenvalues. Track phasing orients the sign. Optional .cis.bw conversion fails after the two tables in this release.",
          "outputBinding": {
            "glob": [
              "*.cis.vecs.tsv",
              "*.cis.lam.txt",
              "*.cis.bw"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The prefix produces .cis.vecs.tsv with per-bin E columns and .cis.lam.txt with regional eigenvalues. Track phasing orients the sign. Optional .cis.bw conversion fails after the two tables in this release."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "phasing_track"
              },
              {
                "input": "phasing_selector"
              },
              {
                "input": "view"
              },
              {
                "input": "n_eigs"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "verbose"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "one-phasing-track",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "phasing_track"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "phasing_selector"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-out-prefix",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out_prefix"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "phasing_track"
              },
              {
                "input": "phasing_selector"
              },
              {
                "input": "view"
              },
              {
                "input": "n_eigs"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "verbose"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "bigwig"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-eigs-cis-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "unphased",
            "label": "Compute within-chromosome eigenvectors",
            "doc": "Use a balanced matrix and a prefix. Inspect prefix.cis.lam.txt for one row per region and prefix.cis.vecs.tsv for per-bin components. With no phasing track the component signs are arbitrary.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "n_eigs"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "phasing_track"
              },
              {
                "input": "phasing_selector"
              },
              {
                "input": "view"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "n_eigs"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a balanced matrix and a prefix. Inspect prefix.cis.lam.txt for one row per region and prefix.cis.vecs.tsv for per-bin components. With no phasing track the component signs are arbitrary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "n_eigs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "cisvec"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              },
              {
                "key": "cis-alt",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded cis alt run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "alternate"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "n_eigs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "cis-alt"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-unphased",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_prefix"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "phasing_track"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "phasing_selector"
                            }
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/eigs-cis",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/cis-alt",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "phased",
            "label": "Orient cis components to a measured track",
            "doc": "Supply a binned TSV with chrom, start, end and a numeric signal on the same grid. An explicit ::E1 selects the header name. The plain staged track uses the fourth column. The output prefix selects both the eigenvalue and vector tables.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "phasing_selector"
              },
              {
                "input": "view"
              },
              {
                "input": "n_eigs"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "phasing_track"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "phasing_selector"
              },
              {
                "input": "view"
              },
              {
                "input": "n_eigs"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a binned TSV with chrom, start, end and a numeric signal on the same grid. An explicit ::E1 selects the header name. The plain staged track uses the fourth column. The output prefix selects both the eigenvalue and vector tables.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "phasing_selector"
                    },
                    "value": "/fixtures/track.tsv::E1"
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": {
                      "class": "File",
                      "location": "view.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "n_eigs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "phase"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              },
              {
                "key": "phase-default-column",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded phase default column run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "phasing_track"
                    },
                    "value": {
                      "class": "File",
                      "location": "track.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "n_eigs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "defaultphase"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-phased",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_prefix"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "phasing_track"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "phasing_selector"
                          }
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/eigs-cis-phased",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/special-01/phase-default-column",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "bigwig",
            "label": "Request a first-component signal track",
            "doc": "The release writes both cis tables before its optional bigWig conversion fails. The converter is absent from this image. Check stderr and the prefix.cis.vecs.tsv and .cis.lam.txt files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bigwig"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "phasing_track"
              },
              {
                "input": "phasing_selector"
              },
              {
                "input": "view"
              },
              {
                "input": "n_eigs"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bigwig"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The release writes both cis tables before its optional bigWig conversion fails. The converter is absent from this image. Check stderr and the prefix.cis.vecs.tsv and .cis.lam.txt files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bigwig"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "big-eig"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bigwig",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_prefix"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bigwig"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "bigwig"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/native-extra-01/eigs-cis-bigwig",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The prefix produces .cis.vecs.tsv with per-bin E columns and .cis.lam.txt with regional eigenvalues. Track phasing orients the sign. Optional .cis.bw conversion fails after the two tables in this release.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "The prefix produces .cis.vecs.tsv with per-bin E columns and .cis.lam.txt with regional eigenvalues. Track phasing orients the sign. Optional .cis.bw conversion fails after the two tables in this release.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "id": "#eigs-trans",
      "class": "CommandLineTool",
      "label": "eigs-trans: Compute components from interchromosomal contacts",
      "doc": "Supply a balanced matrix and an output prefix. Trans computation uses full chromosomes. Inspect the single eigenvalue row in prefix.trans.lam.txt and the per-bin E columns in prefix.trans.vecs.tsv.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "eigs-trans"
      ],
      "inputs": [
        {
          "id": "cool_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the stored bins and upper-triangular pixel counts for this calculation.\nValue: A staged root Cooler HDF5 File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Use the alternate literal URI for a named group. The input must have the grid and weights required by the chosen calculation.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "phasing_track",
          "label": "Phasing track file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -490,
            "prefix": "--phasing-track",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Orient component signs using a signal defined on the matrix bins.\nValue: A staged tab-separated bedGraph-like File. The default value column is the fourth.\nIf omitted: Leave the components unoriented by an external track.\nConditions: Use matching chrom, start and end coordinates followed by numeric values. A header permits named-column selection through the literal selector.\nExample: track.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--phasing-track"
          }
        },
        {
          "id": "phasing_selector",
          "label": "Phasing track and column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -489,
            "prefix": "--phasing-track",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a particular signal column in a backend-visible phasing track.\nValue: One path::column-name or path::one-based-column-number string.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: A named column needs a header. Column zero is rejected. To use the ordinary fourth column, a staged phasing File is sufficient.\nExample: /fixtures/track.tsv::E1",
          "taffish:cli": {
            "origin": "local",
            "long": "--phasing-track"
          }
        },
        {
          "id": "n_eigs",
          "label": "Number of components",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -470,
            "prefix": "--n-eigs"
          },
          "doc": "Purpose: Set how many eigenvalues and per-bin component columns to write.\nValue: Positive integer number of components.\nIf omitted: The installed native parser uses 3.\nConditions: A region needs enough usable bins for the requested decomposition. Unphased vectors may change sign across runs.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--n-eigs"
          }
        },
        {
          "id": "clr_weight_name",
          "label": "Balancing column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -460,
            "prefix": "--clr-weight-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the per-bin balancing multipliers used for this calculation.\nValue: A case-sensitive name in the input HDF5 bins table.\nIf omitted: The installed native parser uses weight.\nConditions: Use a valid balancing column for this operation. The demonstrated inputs have finite per-bin weights.\nExample: weight",
          "taffish:cli": {
            "origin": "local",
            "long": "--clr-weight-name"
          }
        },
        {
          "id": "verbose",
          "label": "Progress detail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Request the command's extra progress or input-reading diagnostics where implemented.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Read stderr as well as the named result. This flag never selects or names an output. Accepted spellings: -v, --verbose.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "out_prefix",
          "label": "Result filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -440,
            "prefix": "--out-prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the base of the companion output filenames.\nValue: One writable path prefix without a required extension.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Writes prefix.trans.lam.txt and prefix.trans.vecs.tsv, with an optional .trans.bw request. Accepted spellings: -o, --out-prefix.\nExample: result",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-prefix",
            "short": "-o"
          }
        },
        {
          "id": "bigwig",
          "label": "Additional bigWig track",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -430,
            "prefix": "--bigwig"
          },
          "doc": "Purpose: Request binary signal-track export after the main results have been calculated.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: The fixed image lacks bedGraphToBigWig. The request can leave the completed main table alongside a nonzero exit. See the output description for this operation.\nExample: Enable --bigwig with a named output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bigwig"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -420,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read .trans.vecs.tsv by bin and .trans.lam.txt over the whole interchromosomal matrix. The CLI rejects custom views. Optional .trans.bw is unavailable with this image's converter set.",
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
          "label": "Job output files",
          "doc": "Read .trans.vecs.tsv by bin and .trans.lam.txt over the whole interchromosomal matrix. The CLI rejects custom views. Optional .trans.bw is unavailable with this image's converter set.",
          "outputBinding": {
            "glob": [
              "*.trans.vecs.tsv",
              "*.trans.lam.txt",
              "*.trans.bw"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read .trans.vecs.tsv by bin and .trans.lam.txt over the whole interchromosomal matrix. The CLI rejects custom views. Optional .trans.bw is unavailable with this image's converter set."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed --view/--regions option always raises NotImplementedError for eigs-trans. This unusable form input is documented rather than bound."
        ],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "phasing_track"
              },
              {
                "input": "phasing_selector"
              },
              {
                "input": "n_eigs"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "verbose"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "one-phasing-track",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "phasing_track"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "phasing_selector"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-out-prefix",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out_prefix"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "phasing_track"
              },
              {
                "input": "phasing_selector"
              },
              {
                "input": "n_eigs"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "verbose"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "bigwig"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-eigs-trans-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "unphased",
            "label": "Compute components from interchromosomal contacts",
            "doc": "Supply a balanced matrix and an output prefix. Trans computation uses full chromosomes. Inspect the single eigenvalue row in prefix.trans.lam.txt and the per-bin E columns in prefix.trans.vecs.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "n_eigs"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "phasing_track"
              },
              {
                "input": "phasing_selector"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "n_eigs"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a balanced matrix and an output prefix. Trans computation uses full chromosomes. Inspect the single eigenvalue row in prefix.trans.lam.txt and the per-bin E columns in prefix.trans.vecs.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "n_eigs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "transvec"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-unphased",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_prefix"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "phasing_track"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "phasing_selector"
                            }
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/eigs-trans",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "phased",
            "label": "Orient trans components to a binned track",
            "doc": "Pass the path to a matching numeric track. The example uses ::4 to select its fourth column. The table contains oriented bin values. A custom --view is rejected by this CLI.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "phasing_selector"
              },
              {
                "input": "n_eigs"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "phasing_track"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "phasing_selector"
              },
              {
                "input": "n_eigs"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass the path to a matching numeric track. The example uses ::4 to select its fourth column. The table contains oriented bin values. A custom --view is rejected by this CLI.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "phasing_selector"
                    },
                    "value": "/fixtures/track.tsv::4"
                  },
                  {
                    "ref": {
                      "input": "n_eigs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "tphase"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              },
              {
                "key": "trans-plain-track",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded trans plain track run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "phasing_track"
                    },
                    "value": {
                      "class": "File",
                      "location": "track.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "weight"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "n_eigs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "trans-plain"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-phased",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_prefix"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "phasing_track"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "phasing_selector"
                          }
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/eigs-trans-phased",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/trans-plain-track",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "bigwig",
            "label": "Request a first trans-component track",
            "doc": "The executable for bigWig conversion is absent in the fixed image. The per-bin and eigenvalue tables are written before the error.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bigwig"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "phasing_track"
              },
              {
                "input": "phasing_selector"
              },
              {
                "input": "n_eigs"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bigwig"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The executable for bigWig conversion is absent in the fixed image. The per-bin and eigenvalue tables are written before the error.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bigwig"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "big-trans"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bigwig",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_prefix"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bigwig"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "bigwig"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/native-extra-01/eigs-trans-bigwig",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read .trans.vecs.tsv by bin and .trans.lam.txt over the whole interchromosomal matrix. The CLI rejects custom views. Optional .trans.bw is unavailable with this image's converter set.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "Read .trans.vecs.tsv by bin and .trans.lam.txt over the whole interchromosomal matrix. The CLI rejects custom views. Optional .trans.bw is unavailable with this image's converter set.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The installed --view/--regions option always raises NotImplementedError for eigs-trans. This unusable form input is documented rather than bound."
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
      "id": "#expected-cis",
      "class": "CommandLineTool",
      "label": "expected-cis: Average cis contacts by diagonal",
      "doc": "Read a balanced matrix and write one row per region and diagonal. The example uses the stored weight, a matching BED view and includes diagonal zero. Inspect n_valid, count.sum, balanced.sum and balanced.avg in cis.tsv.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "expected-cis"
      ],
      "inputs": [
        {
          "id": "cool_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the stored bins and upper-triangular pixel counts for this calculation.\nValue: A staged root Cooler HDF5 File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Use the alternate literal URI for a named group. The input must have the grid and weights required by the chosen calculation.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "nproc",
          "label": "Worker processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -490,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Split supported parts of this calculation across worker processes.\nValue: Integer worker count. A value of 1 uses serial processing.\nIf omitted: The installed native parser uses 1.\nConditions: Choose a count supported by the runtime. Exact random sampling loads the whole pixel table irrespective of chunk settings. Accepted spellings: --nproc, -p.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "chunksize",
          "label": "Pixel records per chunk",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -480,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Set the amount of sparse matrix data processed in a block.\nValue: Positive integer number of pixel records.\nIf omitted: The installed native parser uses 10000000.\nConditions: Larger chunks increase peak working space. This setting does not change the bin width. Accepted spellings: --chunksize, -c.\nExample: 3000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize",
            "short": "-c"
          }
        },
        {
          "id": "output",
          "label": "Output table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -470,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save the tabular result at a chosen location.\nValue: One writable output filename relative to the job directory or available to the backend.\nIf omitted: Print the table to stdout.\nConditions: A file at that path may be replaced. A successful TSV can precede failure of an optional later export. Accepted spellings: --output, -o.\nExample: result.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "view",
          "label": "Analysis regions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -460,
            "prefix": "--view",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the regions and their order for the calculation.\nValue: A three- or four-column BED File: chrom, zero-based start, exclusive end and optional name.\nIf omitted: Use the full chromosomes from the selected input matrix.\nConditions: Use a valid sorted view compatible with the matrix. Region names must also match any expected table. --regions is a deprecated spelling where the parser lists it. Accepted spellings: --view, --regions.\nExample: view.bed",
          "taffish:cli": {
            "origin": "local",
            "long": "--view"
          }
        },
        {
          "id": "smooth",
          "label": "Smooth the cis curve",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--smooth"
          },
          "doc": "Purpose: Append a distance-smoothed expected signal to the original cis table.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Use the smoothed column explicitly downstream if it is the intended denominator.\nExample: Enable --smooth.",
          "taffish:cli": {
            "origin": "local",
            "long": "--smooth"
          }
        },
        {
          "id": "aggregate_smoothed",
          "label": "Pool the smoothed estimate",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -440,
            "prefix": "--aggregate-smoothed"
          },
          "doc": "Purpose: Also report a smoothed cis expectation pooled across regions.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Takes effect with --smooth. Inspect the additional .smoothed.agg column.\nExample: Enable --smooth and --aggregate-smoothed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--aggregate-smoothed"
          }
        },
        {
          "id": "smooth_sigma",
          "label": "Smoothing bandwidth",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -430,
            "prefix": "--smooth-sigma"
          },
          "doc": "Purpose: Change the Gaussian kernel width used to smooth the expected signal in log-distance space.\nValue: A numeric standard deviation on the log-distance scale.\nIf omitted: The installed native parser uses 0.1.\nConditions: Takes effect when smoothing is enabled.\nExample: 0.2",
          "taffish:cli": {
            "origin": "local",
            "long": "--smooth-sigma"
          }
        },
        {
          "id": "clr_weight_name",
          "label": "Balancing column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -420,
            "prefix": "--clr-weight-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the per-bin balancing multipliers used for this calculation.\nValue: A case-sensitive name in the input HDF5 bins table.\nIf omitted: The installed native parser uses weight.\nConditions: Pass a zero-length string as the option's value to request raw counts; omitting the option selects weight. On an unbalanced input for insulation also give --ignore-diags.\nExample: weight",
          "taffish:cli": {
            "origin": "local",
            "long": "--clr-weight-name"
          }
        },
        {
          "id": "ignore_diags",
          "label": "Excluded diagonals",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -410,
            "prefix": "--ignore-diags"
          },
          "doc": "Purpose: Exclude pixels nearest the main diagonal from the calculation.\nValue: Integer number of bin diagonals. Zero retains the main diagonal. One removes it.\nIf omitted: The installed native parser uses 2.\nConditions: Set zero to keep all diagonals. Ignored distances can have missing averages; use dist and dist_bp to locate them.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-diags"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -400,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read the named TSV or stdout. Check region1, region2, dist, dist_bp, n_valid, count.sum and the chosen average or smoothed column. A possible but unobserved pixel contributes zero to raw means.",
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
          "label": "Job output files",
          "doc": "Read the named TSV or stdout. Check region1, region2, dist, dist_bp, n_valid, count.sum and the chosen average or smoothed column. A possible but unobserved pixel contributes zero to raw means.",
          "outputBinding": {
            "glob": [
              "*.tsv"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read the named TSV or stdout. Check region1, region2, dist, dist_bp, n_valid, count.sum and the chosen average or smoothed column. A possible but unobserved pixel contributes zero to raw means."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "output"
              },
              {
                "input": "view"
              },
              {
                "input": "smooth"
              },
              {
                "input": "aggregate_smoothed"
              },
              {
                "input": "smooth_sigma"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "output"
              },
              {
                "input": "view"
              },
              {
                "input": "smooth"
              },
              {
                "input": "aggregate_smoothed"
              },
              {
                "input": "smooth_sigma"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-expected-cis-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "balanced",
            "label": "Average cis contacts by diagonal",
            "doc": "Read a balanced matrix and write one row per region and diagonal. The example uses the stored weight, a matching BED view and includes diagonal zero. Inspect n_valid, count.sum, balanced.sum and balanced.avg in cis.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "view"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "smooth"
              },
              {
                "input": "aggregate_smoothed"
              },
              {
                "input": "smooth_sigma"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "view"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a balanced matrix and write one row per region and diagonal. The example uses the stored weight, a matching BED view and includes diagonal zero. Inspect n_valid, count.sum, balanced.sum and balanced.avg in cis.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": {
                      "class": "File",
                      "location": "view.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "cis.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              },
              {
                "key": "cis-options",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded cis options run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "alternate"
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": {
                      "class": "File",
                      "location": "view.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "chunksize"
                    },
                    "value": 3000
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "alt-cis.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              },
              {
                "key": "balanced-cis-stdout",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded balanced cis stdout run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-balanced",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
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
                              "input": "smooth"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "smooth"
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
                              "input": "clr_weight_name"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "clr_weight_name"
                            },
                            "value": ""
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/expected-cis",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/native-extra-01/cis-options",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/balanced-cis-stdout",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "raw",
            "label": "Average raw counts by distance",
            "doc": "Pass a genuinely empty weight name to use raw counts. Read count.sum, n_valid and count.avg in the stdout or named TSV. Implicit zero-count pixels still contribute to the denominator. In the six-bin example chr1 diagonal one has sum 6 over 3 possible pixels.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "output"
              },
              {
                "input": "view"
              },
              {
                "input": "smooth"
              },
              {
                "input": "aggregate_smoothed"
              },
              {
                "input": "smooth_sigma"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass a genuinely empty weight name to use raw counts. Read count.sum, n_valid and count.avg in the stdout or named TSV. Implicit zero-count pixels still contribute to the denominator. In the six-bin example chr1 diagonal one has sum 6 over 3 possible pixels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": ""
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.cool"
                    }
                  }
                ]
              },
              {
                "key": "raw-cis-named",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded raw cis named run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": ""
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "raw-cis.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-raw",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "clr_weight_name"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "clr_weight_name"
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
                              "input": "smooth"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "smooth"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/expected-raw-cis",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/raw-cis-named",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "smooth",
            "label": "Smooth the distance curve",
            "doc": "Request smoothing and optionally combine curves across regions. Output includes the original and smoothed columns. Inspect .smoothed for each region. Adding --aggregate-smoothed also produces .smoothed.agg. That switch alone leaves the unsmoothed table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "smooth"
              },
              {
                "input": "aggregate_smoothed"
              },
              {
                "input": "smooth_sigma"
              },
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "view"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "smooth"
              },
              {
                "input": "aggregate_smoothed"
              },
              {
                "input": "smooth_sigma"
              },
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request smoothing and optionally combine curves across regions. Output includes the original and smoothed columns. Inspect .smoothed for each region. Adding --aggregate-smoothed also produces .smoothed.agg. That switch alone leaves the unsmoothed table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "smooth"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "aggregate_smoothed"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "smooth_sigma"
                    },
                    "value": 0.2
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "smooth.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              },
              {
                "key": "smooth-regional",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded smooth regional run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "smooth"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "smooth_sigma"
                    },
                    "value": 0.2
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "per-region.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-smooth",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "smooth"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "smooth"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/expected-smooth",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/smooth-regional",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "collection",
            "label": "Read a named matrix resolution",
            "doc": "Provide the backend-visible path to an existing .mcool and its exact HDF5 group as one word. The example prints the balanced cis table for the 10,000-bp group to stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ignore_diags"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "output"
              },
              {
                "input": "view"
              },
              {
                "input": "smooth"
              },
              {
                "input": "aggregate_smoothed"
              },
              {
                "input": "smooth_sigma"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "ignore_diags"
              },
              {
                "input": "matrix_location"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the backend-visible path to an existing .mcool and its exact HDF5 group as one word. The example prints the balanced cis table for the 10,000-bp group to stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "matrix_location"
                    },
                    "value": "/fixtures/collection.mcool::/resolutions/10000"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-collection",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix_location"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "smooth"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "smooth"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/expected-collection",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read the named TSV or stdout. Check region1, region2, dist, dist_bp, n_valid, count.sum and the chosen average or smoothed column. A possible but unobserved pixel contributes zero to raw means.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "Read the named TSV or stdout. Check region1, region2, dist, dist_bp, n_valid, count.sum and the chosen average or smoothed column. A possible but unobserved pixel contributes zero to raw means.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "id": "#expected-trans",
      "class": "CommandLineTool",
      "label": "expected-trans: Average contacts between chromosomes",
      "doc": "Use a balanced matrix with a weight column. The default view gives one rectangle per pair of chromosomes. Read the named TSV and its number of valid bin pairs and balanced sum.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "expected-trans"
      ],
      "inputs": [
        {
          "id": "cool_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the stored bins and upper-triangular pixel counts for this calculation.\nValue: A staged root Cooler HDF5 File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Use the alternate literal URI for a named group. The input must have the grid and weights required by the chosen calculation.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "nproc",
          "label": "Worker processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -490,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Split supported parts of this calculation across worker processes.\nValue: Integer worker count. A value of 1 uses serial processing.\nIf omitted: The installed native parser uses 1.\nConditions: Choose a count supported by the runtime. Exact random sampling loads the whole pixel table irrespective of chunk settings. Accepted spellings: --nproc, -p.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "chunksize",
          "label": "Pixel records per chunk",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -480,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Set the amount of sparse matrix data processed in a block.\nValue: Positive integer number of pixel records.\nIf omitted: The installed native parser uses 10000000.\nConditions: Larger chunks increase peak working space. This setting does not change the bin width. Accepted spellings: --chunksize, -c.\nExample: 3000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize",
            "short": "-c"
          }
        },
        {
          "id": "output",
          "label": "Output table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -470,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save the tabular result at a chosen location.\nValue: One writable output filename relative to the job directory or available to the backend.\nIf omitted: Print the table to stdout.\nConditions: A file at that path may be replaced. A successful TSV can precede failure of an optional later export. Accepted spellings: --output, -o.\nExample: result.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "view",
          "label": "Analysis regions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -460,
            "prefix": "--view",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the regions and their order for the calculation.\nValue: A three- or four-column BED File: chrom, zero-based start, exclusive end and optional name.\nIf omitted: Use the full chromosomes from the selected input matrix.\nConditions: Use a valid sorted view compatible with the matrix. Region names must also match any expected table. --regions is a deprecated spelling where the parser lists it. Accepted spellings: --view, --regions.\nExample: view.bed",
          "taffish:cli": {
            "origin": "local",
            "long": "--view"
          }
        },
        {
          "id": "clr_weight_name",
          "label": "Balancing column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--clr-weight-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the per-bin balancing multipliers used for this calculation.\nValue: A case-sensitive name in the input HDF5 bins table.\nIf omitted: The installed native parser uses weight.\nConditions: Pass a zero-length string as the option's value to request raw counts; omitting the option selects weight. On an unbalanced input for insulation also give --ignore-diags.\nExample: weight",
          "taffish:cli": {
            "origin": "local",
            "long": "--clr-weight-name"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -440,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The named TSV or stdout has one row per paired trans region. Check n_valid before dividing count.sum or balanced.sum by the number of valid bin pairs.",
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
          "label": "Job output files",
          "doc": "The named TSV or stdout has one row per paired trans region. Check n_valid before dividing count.sum or balanced.sum by the number of valid bin pairs.",
          "outputBinding": {
            "glob": [
              "*.tsv"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The named TSV or stdout has one row per paired trans region. Check n_valid before dividing count.sum or balanced.sum by the number of valid bin pairs."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "output"
              },
              {
                "input": "view"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "output"
              },
              {
                "input": "view"
              },
              {
                "input": "clr_weight_name"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-expected-trans-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "balanced",
            "label": "Average contacts between chromosomes",
            "doc": "Use a balanced matrix with a weight column. The default view gives one rectangle per pair of chromosomes. Read the named TSV and its number of valid bin pairs and balanced sum.",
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "view"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a balanced matrix with a weight column. The default view gives one rectangle per pair of chromosomes. Read the named TSV and its number of valid bin pairs and balanced sum.",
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
                    "value": "trans.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              },
              {
                "key": "trans-on-stored-weight",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded trans on stored weight run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "alternate"
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": {
                      "class": "File",
                      "location": "view.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "chunksize"
                    },
                    "value": 3000
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "alt-trans.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              },
              {
                "key": "balanced-trans-stdout",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded balanced trans stdout run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-balanced",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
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
                              "input": "clr_weight_name"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "clr_weight_name"
                            },
                            "value": ""
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/expected-trans",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/native-extra-01/trans-on-stored-weight",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/balanced-trans-stdout",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "raw",
            "label": "Average raw counts across chromosome pairs",
            "doc": "Pass an empty weight name. The example contains one contact in the chr1-by-chr2 rectangle of eight possible bin pairs. The stdout or named TSV reports count.avg of 0.125.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "clr_weight_name"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "output"
              },
              {
                "input": "view"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "clr_weight_name"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass an empty weight name. The example contains one contact in the chr1-by-chr2 rectangle of eight possible bin pairs. The stdout or named TSV reports count.avg of 0.125.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": ""
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.cool"
                    }
                  }
                ]
              },
              {
                "key": "raw-trans-named",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded raw trans named run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": ""
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "raw-trans.tsv"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-raw",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "clr_weight_name"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "clr_weight_name"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/expected-raw-trans",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/raw-trans-named",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The named TSV or stdout has one row per paired trans region. Check n_valid before dividing count.sum or balanced.sum by the number of valid bin pairs.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "The named TSV or stdout has one row per paired trans region. Check n_valid before dividing count.sum or balanced.sum by the number of valid bin pairs.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "id": "#genome-binnify",
      "class": "CommandLineTool",
      "label": "binnify: Bin the usual chromosome names",
      "doc": "Read a two-column chromosome sizes file and give the bin width in bp. Stdout is a headered TSV with a clipped last bin. The default name filter omits scaffoldA from the example.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "genome",
        "binnify"
      ],
      "inputs": [
        {
          "id": "chromsizes_path",
          "label": "Reference lengths",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read sequence names and their lengths to define the usable coordinates.\nValue: A two-column, tab-delimited chromosome sizes File without a header.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Use positive lengths and names matching the reference FASTA when one is also supplied.\nExample: sizes.tsv"
        },
        {
          "id": "binsize",
          "label": "Bin width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20
          },
          "doc": "Purpose: Split each retained sequence into equal-width intervals and clip the final bin.\nValue: Positive integer base pairs per bin.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: A short sequence produces one interval up to its true length.\nExample: 5"
        },
        {
          "id": "all_names",
          "label": "Include scaffold names",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -480,
            "prefix": "--all-names"
          },
          "doc": "Purpose: Retain every sequence name in the sizes file for binning.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Without it, this implementation keeps its usual chr-number, chrX/chrY and chrM patterns.\nExample: Enable --all-names.",
          "taffish:cli": {
            "origin": "local",
            "long": "--all-names"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -470,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Stdout contains chrom, start and end with a header. The final interval can be shorter than the bin size.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Stdout contains chrom, start and end with a header. The final interval can be shorter than the bin size."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "chromsizes_path"
              },
              {
                "input": "binsize"
              },
              {
                "input": "all_names"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-chromsizes-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "chromsizes_path"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-binsize",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "binsize"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "positive-binsize",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "binsize"
              },
              "value": 0
            },
            "doc": "Use a positive width in bases.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
                    "input": "binsize"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "chromsizes_path"
              },
              {
                "input": "binsize"
              },
              {
                "input": "all_names"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-binnify-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "canonical",
            "label": "Bin the usual chromosome names",
            "doc": "Read a two-column chromosome sizes file and give the bin width in bp. Stdout is a headered TSV with a clipped last bin. The default name filter omits scaffoldA from the example.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "chromsizes_path"
              },
              {
                "input": "binsize"
              },
              {
                "input": "all_names"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "chromsizes_path"
              },
              {
                "input": "binsize"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a two-column chromosome sizes file and give the bin width in bp. Stdout is a headered TSV with a clipped last bin. The default name filter omits scaffoldA from the example.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "chromsizes_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sizes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "binsize"
                    },
                    "value": 5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-canonical",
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
                      "op": "defined",
                      "ref": {
                        "input": "chromsizes_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "binsize"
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
                              "input": "all_names"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "all_names"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/binnify",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "all",
            "label": "Bin every sequence in the sizes file",
            "doc": "Enable --all-names to include scaffolds as well as the usual chromosomes. At width 5 the eight-base scaffold ends with the interval [5,8).",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "all_names"
              },
              {
                "input": "chromsizes_path"
              },
              {
                "input": "binsize"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "all_names"
              },
              {
                "input": "chromsizes_path"
              },
              {
                "input": "binsize"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable --all-names to include scaffolds as well as the usual chromosomes. At width 5 the eight-base scaffold ends with the interval [5,8).",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "all_names"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chromsizes_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sizes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "binsize"
                    },
                    "value": 5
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
                        "input": "chromsizes_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "binsize"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "all_names"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "all_names"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/binnify-all",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout contains chrom, start and end with a header. The final interval can be shorter than the bin size.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-binnify-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-binnify-help/stdout",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-binnify-help/stderr",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-binnify-help/exit.json"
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
      "id": "#genome-digest",
      "class": "CommandLineTool",
      "label": "digest: Compute fragment intervals from a reference",
      "doc": "Give a chromosome sizes file, a matching FASTA and an enzyme name. Success would print interval rows for the reference. This exact image reaches the FASTA reader but then reports that Biopython is required. Inspect stderr.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "genome",
        "digest"
      ],
      "inputs": [
        {
          "id": "chromsizes_path",
          "label": "Reference lengths",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read sequence names and their lengths to define the usable coordinates.\nValue: A two-column, tab-delimited chromosome sizes File without a header.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Use positive lengths and names matching the reference FASTA when one is also supplied.\nExample: sizes.tsv"
        },
        {
          "id": "fasta_path",
          "label": "Reference FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the reference bases for the requested intervals or fragments.\nValue: An indexed FASTA File with matching sequence names; an adjacent .fai can be staged.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: If the index is absent pyfaidx may try to create one next to the FASTA, requiring write access. Supply a matching index for read-only staging.\nExample: sequences.fa",
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "enzyme_name",
          "label": "Restriction enzyme name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the recognition rule used to compute reference fragment intervals.\nValue: A named enzyme in the restriction dictionary expected by bioframe.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: The fixed image lacks Biopython and reports an import error for the normal call. No fragment table was produced.\nExample: EcoRI"
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -470,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: The native result is a fragment coordinate table on stdout. With this exact image Biopython is absent, so the error appears on stderr and no table is produced.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: The native result is a fragment coordinate table on stdout. With this exact image Biopython is absent, so the error appears on stderr and no table is produced."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "chromsizes_path"
              },
              {
                "input": "fasta_path"
              },
              {
                "input": "enzyme_name"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-chromsizes-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "chromsizes_path"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-fasta-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "fasta_path"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-enzyme-name",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "enzyme_name"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "chromsizes_path"
              },
              {
                "input": "fasta_path"
              },
              {
                "input": "enzyme_name"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-digest-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "digest",
            "label": "Compute fragment intervals from a reference",
            "doc": "Give a chromosome sizes file, a matching FASTA and an enzyme name. Success would print interval rows for the reference. This exact image reaches the FASTA reader but then reports that Biopython is required. Inspect stderr.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "chromsizes_path"
              },
              {
                "input": "fasta_path"
              },
              {
                "input": "enzyme_name"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "chromsizes_path"
              },
              {
                "input": "fasta_path"
              },
              {
                "input": "enzyme_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a chromosome sizes file, a matching FASTA and an enzyme name. Success would print interval rows for the reference. This exact image reaches the FASTA reader but then reports that Biopython is required. Inspect stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "chromsizes_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sizes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sequences.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "enzyme_name"
                    },
                    "value": "EcoRI"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-digest",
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
                      "op": "defined",
                      "ref": {
                        "input": "chromsizes_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "enzyme_name"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/digest",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native result is a fragment coordinate table on stdout. With this exact image Biopython is absent, so the error appears on stderr and no table is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-digest-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-digest-help/stdout",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-digest-help/stderr",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-digest-help/exit.json"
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
      "id": "#genome-fetch-chromsizes",
      "class": "CommandLineTool",
      "label": "fetch-chromsizes: Look up an assembly's chromosome lengths",
      "doc": "Give an assembly ID known to the packaged bioframe definitions. The tested hg38 lookup reads packaged local data and prints a name and length header without network access. Unknown identifiers raise an assembly lookup error.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "genome",
        "fetch-chromsizes"
      ],
      "inputs": [
        {
          "id": "db",
          "label": "Assembly identifier",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the chromosome names and lengths for a locally known assembly.\nValue: A short assembly identifier, such as hg38.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: This packaging release uses bioframe 0.7.2's bundled assembly provider. Unknown IDs raise an error.\nExample: hg38"
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -490,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Stdout contains a header and assembly-specific sequence names and lengths in bases. Unknown assembly IDs fail instead of fetching a substitute.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Stdout contains a header and assembly-specific sequence names and lengths in bases. Unknown assembly IDs fail instead of fetching a substitute."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "db"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-db",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "db"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "db"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-fetch-chromsizes-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "lookup",
            "label": "Look up an assembly's chromosome lengths",
            "doc": "Give an assembly ID known to the packaged bioframe definitions. The tested hg38 lookup reads packaged local data and prints a name and length header without network access. Unknown identifiers raise an assembly lookup error.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "db"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give an assembly ID known to the packaged bioframe definitions. The tested hg38 lookup reads packaged local data and prints a name and length header without network access. Unknown identifiers raise an assembly lookup error.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "hg38"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-lookup",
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
                      "op": "defined",
                      "ref": {
                        "input": "db"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/fetch",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout contains a header and assembly-specific sequence names and lengths in bases. Unknown assembly IDs fail instead of fetching a substitute.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-fetch-chromsizes-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-fetch-chromsizes-help/stdout",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-fetch-chromsizes-help/stderr",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-fetch-chromsizes-help/exit.json"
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
      "id": "#genome-gc",
      "class": "CommandLineTool",
      "label": "gc: Calculate GC fractions for a bin table",
      "doc": "Read a headered TSV of zero-based half-open intervals and a matching FASTA. Stdout adds GC. With the switch omitted the denominator excludes N. Four GC bases in ten mapped bases give 0.4 in the first example interval.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "genome",
        "gc"
      ],
      "inputs": [
        {
          "id": "bins_path",
          "label": "Bin intervals",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the genomic intervals for which per-bin annotations are required.\nValue: A staged, headered tab-separated File with chrom, start and end.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Use zero-based half-open bounds. genome gc also supports a finite externally supplied stdin stream.\nExample: regions.tsv"
        },
        {
          "id": "stream",
          "label": "Read bin intervals from stdin",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-"
          },
          "doc": "Purpose: Bind the literal dash in place of the bins filename and let the caller provide the data stream.\nValue: A no-value switch in this form. The native positional word is -.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: Connect a finite tab-separated stream with chrom, start and end headers. The CWL form itself does not create a stdin producer.\nExample: Enable this input and supply the contents of regions.tsv on stdin."
        },
        {
          "id": "fasta_path",
          "label": "Reference FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the reference bases for the requested intervals or fragments.\nValue: An indexed FASTA File with matching sequence names; an adjacent .fai can be staged.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: If the index is absent pyfaidx may try to create one next to the FASTA, requiring write access. Supply a matching index for read-only staging.\nExample: sequences.fa",
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "mapped_only",
          "label": "Use the full interval in the GC denominator",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -480,
            "prefix": "--mapped-only"
          },
          "doc": "Purpose: This release maps the explicit --mapped-only switch to False. It divides the number of G and C bases by all positions, including N.\nValue: A switch taking no value. Omission keeps the native True default.\nIf omitted: The parser leaves mapped_only true. The GC denominator excludes N bases.\nConditions: On AACCGGTTAANN, passing the flag yields 4/12. Omission yields 4/10. The same distinction holds for named files and stdin.\nExample: Enable --mapped-only to reproduce 0.3333333333333333 for the 12-base example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mapped-only"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -470,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Stdout is a headered table with an added GC fraction. Omitting --mapped-only excludes N from the denominator, while explicitly passing it includes N. Leave the FASTA alongside its existing .fai wherever possible.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "A dash in place of bins_path reads a finite headered TSV from the calling environment. With a staged bins File leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Stdout is a headered table with an added GC fraction. Omitting --mapped-only excludes N from the denominator, while explicitly passing it includes N. Leave the FASTA alongside its existing .fai wherever possible."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "bins_path"
              },
              {
                "input": "stream"
              },
              {
                "input": "fasta_path"
              },
              {
                "input": "mapped_only"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-bins-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "bins_path"
                    }
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "stream"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "stream"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-bins-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "bins_path"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "stream"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-fasta-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "fasta_path"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "bins_path"
              },
              {
                "input": "stream"
              },
              {
                "input": "fasta_path"
              },
              {
                "input": "mapped_only"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-gc-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "file",
            "label": "Calculate GC fractions for a bin table",
            "doc": "Read a headered TSV of zero-based half-open intervals and a matching FASTA. Stdout adds GC. With the switch omitted the denominator excludes N. Four GC bases in ten mapped bases give 0.4 in the first example interval.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bins_path"
              },
              {
                "input": "fasta_path"
              },
              {
                "input": "stream"
              },
              {
                "input": "mapped_only"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins_path"
              },
              {
                "input": "fasta_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a headered TSV of zero-based half-open intervals and a matching FASTA. Stdout adds GC. With the switch omitted the denominator excludes N. Four GC bases in ten mapped bases give 0.4 in the first example interval.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sequences.fa"
                    }
                  }
                ]
              },
              {
                "key": "file-flag",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded file flag run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mapped_only"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bins_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sequences.fa"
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins_path"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "stream"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "stream"
                              },
                              "value": true
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bins_path"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/gc",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/gc-01/file-flag",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "stream",
            "label": "Calculate GC for a finite bin stream",
            "doc": "Pass a dash for the bin table and connect a finite headered TSV on stdin. Supply the FASTA as the other positional argument. The minimal example explicitly supplies --mapped-only and therefore divides by full interval width, including N. The alternative without that flag uses mapped bases.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite headered TSV supplied by the calling environment."
            },
            "inputs": [
              {
                "input": "mapped_only"
              },
              {
                "input": "stream"
              },
              {
                "input": "fasta_path"
              },
              {
                "input": "bins_path"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "mapped_only"
              },
              {
                "input": "stream"
              },
              {
                "input": "fasta_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass a dash for the bin table and connect a finite headered TSV on stdin. Supply the FASTA as the other positional argument. The minimal example explicitly supplies --mapped-only and therefore divides by full interval width, including N. The alternative without that flag uses mapped bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Finite TSV bytes from regions.tsv, with chrom, start and end columns."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mapped_only"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fasta_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sequences.fa"
                    }
                  }
                ]
              },
              {
                "key": "stream-default",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded stream default run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Finite TSV bytes from regions.tsv, with chrom, start and end columns."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fasta_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sequences.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stream",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins_path"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "stream"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "stream"
                              },
                              "value": true
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta_path"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stream"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stream"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/gc-stream",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/gc-01/stream-default",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout is a headered table with an added GC fraction. Omitting --mapped-only excludes N from the denominator, while explicitly passing it includes N. Leave the FASTA alongside its existing .fai wherever possible.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-gc-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-gc-help/stdout",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-gc-help/stderr",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-gc-help/exit.json"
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
      "id": "#genome-genecov",
      "class": "CommandLineTool",
      "label": "genecov: Measure mRNA overlaps per bin",
      "doc": "Supply a headered chrom/start/end table and a UCSC assembly ID. This command requests the assembly's all_mrna table. Without the resource it fails offline. With a checked local response fixture, coverage is the union length in bp and count is the number of overlaps. Divide by bin width yourself for a fraction.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "genome",
        "genecov"
      ],
      "inputs": [
        {
          "id": "bins_path",
          "label": "Bin intervals",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the genomic intervals for which per-bin annotations are required.\nValue: A staged, headered tab-separated File with chrom, start and end.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Supply a named headered file. This branch passes the bins argument to pandas as a pathname.\nExample: regions.tsv"
        },
        {
          "id": "db",
          "label": "Assembly identifier",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the UCSC all_mrna table used to annotate the input bins.\nValue: A short assembly identifier, such as hg38.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: The native CLI passes a database name to UCSCClient. A local alignment filename supplied here is also treated as a database name.\nExample: hg38"
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -480,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: With access to all_mrna the headered stdout table has coverage in bases and count of overlapping alignments. A local response fixture produced 7 bases and 2 overlaps across a 12-base bin. No live UCSC result was verified.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: With access to all_mrna the headered stdout table has coverage in bases and count of overlapping alignments. A local response fixture produced 7 bases and 2 overlaps across a 12-base bin. No live UCSC result was verified."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "bins_path"
              },
              {
                "input": "db"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-bins-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "bins_path"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-db",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "db"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "bins_path"
              },
              {
                "input": "db"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-genecov-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "assembly",
            "label": "Measure mRNA overlaps per bin",
            "doc": "Supply a headered chrom/start/end table and a UCSC assembly ID. This command requests the assembly's all_mrna table. Without the resource it fails offline. With a checked local response fixture, coverage is the union length in bp and count is the number of overlaps. Divide by bin width yourself for a fraction.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bins_path"
              },
              {
                "input": "db"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins_path"
              },
              {
                "input": "db"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a headered chrom/start/end table and a UCSC assembly ID. This command requests the assembly's all_mrna table. Without the resource it fails offline. With a checked local response fixture, coverage is the union length in bp and count is the number of overlaps. Divide by bin width yourself for a fraction.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "hg38"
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
                        "input": "bins_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/genecov",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With access to all_mrna the headered stdout table has coverage in bases and count of overlapping alignments. A local response fixture produced 7 bases and 2 overlaps across a 12-base bin. No live UCSC result was verified.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-genecov-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-genecov-help/stdout",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-genecov-help/stderr",
              "../../../../../../logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-genome-genecov-help/exit.json"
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
      "id": "#insulation",
      "class": "CommandLineTool",
      "label": "insulation: Score insulation at base-pair windows",
      "doc": "Give a balanced map and one or more windows divisible by its bin size. Inspect log2_insulation_score_<bp>, valid-pixel counts, boundary strength and calls for each window. --append-raw-scores adds sums to the TSV.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "insulation"
      ],
      "inputs": [
        {
          "id": "in_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the original bin order and pixel values as the source of the operation.\nValue: A staged single-resolution .cool File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: A staged input is read-only. The alternative URI can select an accessible collection inside an HDF5 file.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "window",
          "label": "Insulation windows",
          "type": [
            "null",
            {
              "type": "array",
              "items": "int"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20
          },
          "doc": "Purpose: Compute one score, strength and boundary-call series for each supplied window width.\nValue: An ordered array of positive integer widths passed as separate positionals. Normally bp, or bins with --window-pixels.\nIf omitted: Print or write the bin metadata table without score or boundary columns.\nConditions: In bp, each value must be divisible by the matrix bin width. With no windows only bin metadata is returned.\nExample: [40000, 60000]"
        },
        {
          "id": "nproc",
          "label": "Worker processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -480,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Split supported parts of this calculation across worker processes.\nValue: Integer worker count. A value of 1 uses serial processing.\nIf omitted: The installed native parser uses 1.\nConditions: Choose a count supported by the runtime. Exact random sampling loads the whole pixel table irrespective of chunk settings. Accepted spellings: --nproc, -p.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "output",
          "label": "Output table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -470,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save the tabular result at a chosen location.\nValue: One writable output filename relative to the job directory or available to the backend.\nIf omitted: Print the table to stdout.\nConditions: A file at that path may be replaced. A successful TSV can precede failure of an optional later export. Accepted spellings: --output, -o.\nExample: result.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "view",
          "label": "Analysis regions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -460,
            "prefix": "--view",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the regions and their order for the calculation.\nValue: A three- or four-column BED File: chrom, zero-based start, exclusive end and optional name.\nIf omitted: Use the full chromosomes from the selected input matrix.\nConditions: Use a valid sorted view compatible with the matrix. Region names must also match any expected table. --regions is a deprecated spelling where the parser lists it. Accepted spellings: --view, --regions.\nExample: view.bed",
          "taffish:cli": {
            "origin": "local",
            "long": "--view"
          }
        },
        {
          "id": "ignore_diags",
          "label": "Excluded diagonals",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--ignore-diags"
          },
          "doc": "Purpose: Exclude pixels nearest the main diagonal from the calculation.\nValue: Integer number of bin diagonals. Zero retains the main diagonal. One removes it.\nIf omitted: Read ignore_diags from the chosen balancing dataset.\nConditions: If omitted the selected balancing dataset must carry its ignore_diags attribute. Use an explicit value when the dataset has no such metadata.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-diags"
          }
        },
        {
          "id": "clr_weight_name",
          "label": "Balancing column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -440,
            "prefix": "--clr-weight-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the per-bin balancing multipliers used for this calculation.\nValue: A case-sensitive name in the input HDF5 bins table.\nIf omitted: The installed native parser uses weight.\nConditions: Pass a zero-length string as the option's value to request raw counts; omitting the option selects weight. On an unbalanced input for insulation also give --ignore-diags.\nExample: weight",
          "taffish:cli": {
            "origin": "local",
            "long": "--clr-weight-name"
          }
        },
        {
          "id": "min_frac_valid_pixels",
          "label": "Minimum valid pixel fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -430,
            "prefix": "--min-frac-valid-pixels"
          },
          "doc": "Purpose: Mask insulation scores with too few valid pixels before boundary detection.\nValue: A fraction of the available diamond pixels, between 0 and 1 for the stated use.\nIf omitted: The installed native parser uses 0.66.\nConditions: Use n_valid_pixels_<bp> to interpret the raw count behind this mask.\nExample: 0.5",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-frac-valid-pixels"
          }
        },
        {
          "id": "min_dist_bad_bin",
          "label": "Exclusion near masked bins",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -420,
            "prefix": "--min-dist-bad-bin"
          },
          "doc": "Purpose: Mask bins close to a bad bin before calling insulation boundaries.\nValue: Integer minimum distance in bins, not base pairs.\nIf omitted: The installed native parser uses 0.\nConditions: Interpreting surviving calls requires inspecting is_bad_bin and window-specific validity.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-dist-bad-bin"
          }
        },
        {
          "id": "threshold",
          "label": "Boundary strength threshold",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -410,
            "prefix": "--threshold",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the rule used to flag a boundary as strong.\nValue: Text Li or Otsu for histogram thresholding, or a numeric cutoff supplied as text.\nIf omitted: The installed native parser uses 0.\nConditions: A finite usable strength distribution is needed for histogram methods. Otsu failed on the documented NaN-range fixture. A numeric cutoff is reproducible there.\nExample: 0.02",
          "taffish:cli": {
            "origin": "local",
            "long": "--threshold"
          }
        },
        {
          "id": "window_pixels",
          "label": "Measure windows in bins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -400,
            "prefix": "--window-pixels"
          },
          "doc": "Purpose: Interpret each WINDOW value as a number of matrix bins and convert it to bp for column names.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: The input must have a fixed bin width. At 10,000 bp, 4 denotes a 40,000-bp window.\nExample: Enable --window-pixels with [4, 6].",
          "taffish:cli": {
            "origin": "local",
            "long": "--window-pixels"
          }
        },
        {
          "id": "append_raw_scores",
          "label": "Raw insulation columns",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -390,
            "prefix": "--append-raw-scores"
          },
          "doc": "Purpose: Include per-window count and balanced sums along with valid-pixel counts in the output.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Inspect sum_counts_<bp>, sum_balanced_<bp> and n_valid_pixels_<bp> together with the log2 score.\nExample: Enable --append-raw-scores.",
          "taffish:cli": {
            "origin": "local",
            "long": "--append-raw-scores"
          }
        },
        {
          "id": "chunksize",
          "label": "Pixel records per chunk",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -380,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Set the amount of sparse matrix data processed in a block.\nValue: Positive integer number of pixel records.\nIf omitted: The installed native parser uses 20000000.\nConditions: Larger chunks increase peak working space. This setting does not change the bin width.\nExample: 3000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize"
          }
        },
        {
          "id": "verbose",
          "label": "Progress detail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -370,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Request the command's extra progress or input-reading diagnostics where implemented.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Read stderr as well as the named result. This flag never selects or names an output.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose"
          }
        },
        {
          "id": "bigwig",
          "label": "Additional bigWig track",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -360,
            "prefix": "--bigwig"
          },
          "doc": "Purpose: Request binary signal-track export after the main results have been calculated.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: The fixed image lacks bedGraphToBigWig. The request can leave the completed main table alongside a nonzero exit. See the output description for this operation.\nExample: Enable --bigwig with a named output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bigwig"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -350,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The TSV includes per-window log2 scores, valid-pixel counts, strengths and calls. Window suffixes are in bp. With no windows there are only bin metadata columns. Check subset, masking and boundary threshold before interpreting a call.",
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
          "label": "Job output files",
          "doc": "The TSV includes per-window log2 scores, valid-pixel counts, strengths and calls. Window suffixes are in bp. With no windows there are only bin metadata columns. Check subset, masking and boundary threshold before interpreting a call.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.bw"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The TSV includes per-window log2 scores, valid-pixel counts, strengths and calls. Window suffixes are in bp. With no windows there are only bin metadata columns. Check subset, masking and boundary threshold before interpreting a call."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "in_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "window"
              },
              {
                "input": "nproc"
              },
              {
                "input": "output"
              },
              {
                "input": "view"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "min_frac_valid_pixels"
              },
              {
                "input": "min_dist_bad_bin"
              },
              {
                "input": "threshold"
              },
              {
                "input": "window_pixels"
              },
              {
                "input": "append_raw_scores"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-in-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "in_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-in-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "in_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "in_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "window"
              },
              {
                "input": "nproc"
              },
              {
                "input": "output"
              },
              {
                "input": "view"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "min_frac_valid_pixels"
              },
              {
                "input": "min_dist_bad_bin"
              },
              {
                "input": "threshold"
              },
              {
                "input": "window_pixels"
              },
              {
                "input": "append_raw_scores"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bigwig"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-insulation-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "bases",
            "label": "Score insulation at base-pair windows",
            "doc": "Give a balanced map and one or more windows divisible by its bin size. Inspect log2_insulation_score_<bp>, valid-pixel counts, boundary strength and calls for each window. --append-raw-scores adds sums to the TSV.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "append_raw_scores"
              },
              {
                "input": "threshold"
              },
              {
                "input": "output"
              },
              {
                "input": "in_path"
              },
              {
                "input": "window"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "view"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "min_frac_valid_pixels"
              },
              {
                "input": "min_dist_bad_bin"
              },
              {
                "input": "window_pixels"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "append_raw_scores"
              },
              {
                "input": "threshold"
              },
              {
                "input": "output"
              },
              {
                "input": "in_path"
              },
              {
                "input": "window"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a balanced map and one or more windows divisible by its bin size. Inspect log2_insulation_score_<bp>, valid-pixel counts, boundary strength and calls for each window. --append-raw-scores adds sums to the TSV.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "append_raw_scores"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": "0"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "ins.tsv"
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": [
                      40000,
                      60000
                    ]
                  }
                ]
              },
              {
                "key": "insulation-controls",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded insulation controls run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": {
                      "class": "File",
                      "location": "view.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "alternate"
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "min_frac_valid_pixels"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "min_dist_bad_bin"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": "0.02"
                  },
                  {
                    "ref": {
                      "input": "chunksize"
                    },
                    "value": 3000
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "alt-ins.tsv"
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": [
                      40000
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bases",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "window"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "window"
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
                              "input": "window_pixels"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "window_pixels"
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                              "input": "clr_weight_name"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "clr_weight_name"
                            },
                            "value": ""
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/insulation-bp",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/special-01/insulation-controls",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "pixels",
            "label": "Score insulation at windows in bins",
            "doc": "Set --window-pixels. The example's 4 and 6 bins at 10,000 bp produce the same 40,000 and 60,000 bp columns and values as the base-pair example.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "window_pixels"
              },
              {
                "input": "append_raw_scores"
              },
              {
                "input": "threshold"
              },
              {
                "input": "output"
              },
              {
                "input": "in_path"
              },
              {
                "input": "window"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "view"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "min_frac_valid_pixels"
              },
              {
                "input": "min_dist_bad_bin"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "window_pixels"
              },
              {
                "input": "append_raw_scores"
              },
              {
                "input": "threshold"
              },
              {
                "input": "output"
              },
              {
                "input": "in_path"
              },
              {
                "input": "window"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set --window-pixels. The example's 4 and 6 bins at 10,000 bp produce the same 40,000 and 60,000 bp columns and values as the base-pair example.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "window_pixels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "append_raw_scores"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": "0"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "ins-bins.tsv"
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": [
                      4,
                      6
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pixels",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "window"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "window"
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
                            "input": "window_pixels"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "window_pixels"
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                              "input": "clr_weight_name"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "clr_weight_name"
                            },
                            "value": ""
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/insulation-bins",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "raw",
            "label": "Score raw contacts",
            "doc": "Supply an empty weight name and explicitly choose the number of ignored diagonals. Inspect the window-specific score and call columns in the output TSV.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "threshold"
              },
              {
                "input": "output"
              },
              {
                "input": "in_path"
              },
              {
                "input": "window"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "view"
              },
              {
                "input": "min_frac_valid_pixels"
              },
              {
                "input": "min_dist_bad_bin"
              },
              {
                "input": "window_pixels"
              },
              {
                "input": "append_raw_scores"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "clr_weight_name"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "threshold"
              },
              {
                "input": "output"
              },
              {
                "input": "in_path"
              },
              {
                "input": "window"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply an empty weight name and explicitly choose the number of ignored diagonals. Inspect the window-specific score and call columns in the output TSV.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": ""
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": "0"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "ins-raw.tsv"
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": [
                      40000
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-raw",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "window"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "window"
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
                            "input": "clr_weight_name"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "clr_weight_name"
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/insulation-raw",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "bin-metadata",
            "label": "Return bin metadata without a score",
            "doc": "Omitting every window returns chrom, start, end, region and is_bad_bin. There are no window score or boundary columns. This is the observed behavior of 0.7.1.",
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
                "input": "in_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "window"
              },
              {
                "input": "nproc"
              },
              {
                "input": "view"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "min_frac_valid_pixels"
              },
              {
                "input": "min_dist_bad_bin"
              },
              {
                "input": "threshold"
              },
              {
                "input": "window_pixels"
              },
              {
                "input": "append_raw_scores"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "in_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Omitting every window returns chrom, start, end, region and is_bad_bin. There are no window score or boundary columns. This is the observed behavior of 0.7.1.",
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
                    "value": "only-bins.tsv"
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bin-metadata",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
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
                              "input": "window"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "window"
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/special-01/just-bins",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "bigwig",
            "label": "Request a track for each window",
            "doc": "Provide a TSV path, one or more windows and --bigwig. The TSV is produced first. This release then reports the missing bedGraphToBigWig converter.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bigwig"
              },
              {
                "input": "output"
              },
              {
                "input": "in_path"
              },
              {
                "input": "window"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "view"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "min_frac_valid_pixels"
              },
              {
                "input": "min_dist_bad_bin"
              },
              {
                "input": "threshold"
              },
              {
                "input": "window_pixels"
              },
              {
                "input": "append_raw_scores"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bigwig"
              },
              {
                "input": "output"
              },
              {
                "input": "in_path"
              },
              {
                "input": "window"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a TSV path, one or more windows and --bigwig. The TSV is produced first. This release then reports the missing bedGraphToBigWig converter.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bigwig"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "big-ins.tsv"
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": [
                      40000
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bigwig",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "bigwig"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "bigwig"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "window"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "window"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/native-extra-01/ins-bigwig",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. The TSV includes per-window log2 scores, valid-pixel counts, strengths and calls. Window suffixes are in bp. With no windows there are only bin metadata columns. Check subset, masking and boundary threshold before interpreting a call.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "The TSV includes per-window log2 scores, valid-pixel counts, strengths and calls. Window suffixes are in bp. With no windows there are only bin metadata columns. Check subset, masking and boundary threshold before interpreting a call.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "id": "#pileup",
      "class": "CommandLineTool",
      "label": "pileup: Aggregate windows around single intervals",
      "doc": "Supply a BED file and explicitly select BED. Set the flank in bp around each interval center. NPZ contains pileup and, with --store-snips, stack: one window per feature along axis zero. Default aggregate none calculates the NaN-aware mean.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "pileup"
      ],
      "inputs": [
        {
          "id": "cool_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the stored bins and upper-triangular pixel counts for this calculation.\nValue: A staged root Cooler HDF5 File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Use the alternate literal URI for a named group. The input must have the grid and weights required by the chosen calculation.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "features",
          "label": "Feature intervals",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the genomic centers of the windows to extract.\nValue: A BED File with three interval columns or a BEDPE File with six anchor columns.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Explicitly choose BED or BEDPE. Paired anchors must be compatible with the same cis view region for the stated task.\nExample: features.bedpe"
        },
        {
          "id": "view",
          "label": "Analysis regions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -480,
            "prefix": "--view",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the regions and their order for the calculation.\nValue: A three- or four-column BED File: chrom, zero-based start, exclusive end and optional name.\nIf omitted: Use the full chromosomes from the selected input matrix.\nConditions: Use a valid sorted view compatible with the matrix. Region names must also match any expected table. --regions is a deprecated spelling where the parser lists it. Accepted spellings: --view, --regions.\nExample: view.bed",
          "taffish:cli": {
            "origin": "local",
            "long": "--view"
          }
        },
        {
          "id": "expected",
          "label": "Cis expected table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -470,
            "prefix": "--expected",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Normalize snippets to an expected signal at their genomic separation.\nValue: A staged headered cis expectation TSV, using balanced.avg by default.\nIf omitted: Extract balanced, unnormalized snippets without dividing by expected.\nConditions: Use the same bin width and view names as the collection; default whole chromosomes can be used without a view file.\nExample: cis.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--expected"
          }
        },
        {
          "id": "expected_selector",
          "label": "Expected table and column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -469,
            "prefix": "--expected",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read a specific named expectation from a backend-visible TSV.\nValue: One path::column-name string.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The named numeric column must be present and compatible with the requested contact type.\nExample: /fixtures/cis.tsv::balanced.avg",
          "taffish:cli": {
            "origin": "local",
            "long": "--expected"
          }
        },
        {
          "id": "flank",
          "label": "Window flank",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -460,
            "prefix": "--flank"
          },
          "doc": "Purpose: Extend the extraction window on each side of the feature center.\nValue: Number of base pairs on one side.\nIf omitted: The installed native parser uses 100000.\nConditions: The bin size determines the resulting pixel dimensions. At 10,000-bp resolution the example's flank produces a 3 by 3 window.\nExample: 10000",
          "taffish:cli": {
            "origin": "local",
            "long": "--flank"
          }
        },
        {
          "id": "features_format",
          "label": "Feature layout",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "auto",
                "BED",
                "BEDPE"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--features-format"
          },
          "doc": "Purpose: Select one anchored interval or two paired intervals per row.\nValue: BED uses three coordinates and BEDPE uses six. The parser also recognizes auto.\nIf omitted: The installed native parser uses auto.\nConditions: Automatic detection is unimplemented in this release. Select BED or BEDPE explicitly for data runs.\nExample: BEDPE",
          "taffish:cli": {
            "origin": "local",
            "long": "--features-format"
          }
        },
        {
          "id": "clr_weight_name",
          "label": "Balancing column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -440,
            "prefix": "--clr-weight-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the per-bin balancing multipliers used for this calculation.\nValue: A case-sensitive name in the input HDF5 bins table.\nIf omitted: The installed native parser uses weight.\nConditions: Use an existing weight column for the demonstrated normalized or balanced windows; no raw empty-string case is promised here.\nExample: weight",
          "taffish:cli": {
            "origin": "local",
            "long": "--clr-weight-name"
          }
        },
        {
          "id": "out",
          "label": "Array output file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -430,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the aggregate, and optionally the underlying snippets, to a binary array container.\nValue: One writable output filename.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: For NPZ use .npz or NumPy appends it. In HDF5 mode the literal name is used and an existing file can be truncated. Accepted spellings: -o, --out.\nExample: off.h5",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-o"
          }
        },
        {
          "id": "out_format",
          "label": "Array container",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "NPZ",
                "HDF5"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -420,
            "prefix": "--out-format"
          },
          "doc": "Purpose: Choose how the pileup and optional stack are stored.\nValue: NPZ for NumPy archives or HDF5 for datasets named pileup and optionally stack.\nIf omitted: The installed native parser uses NPZ.\nConditions: Match the filename to the selected format so downstream readers open the correct type.\nExample: HDF5",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-format"
          }
        },
        {
          "id": "store_snips",
          "label": "Retain individual windows",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -410,
            "prefix": "--store-snips"
          },
          "doc": "Purpose: Store a feature-by-row-by-column stack along with the aggregate matrix.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Storage scales with the number of features and the area of each window.\nExample: Enable --store-snips.",
          "taffish:cli": {
            "origin": "local",
            "long": "--store-snips"
          }
        },
        {
          "id": "nproc",
          "label": "Worker processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -400,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Split supported parts of this calculation across worker processes.\nValue: Integer worker count. A value of 1 uses serial processing.\nIf omitted: The installed native parser uses 1.\nConditions: Choose a count supported by the runtime. Exact random sampling loads the whole pixel table irrespective of chunk settings. Accepted spellings: -p, --nproc.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "ignore_diags",
          "label": "Excluded diagonals",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -390,
            "prefix": "--ignore-diags"
          },
          "doc": "Purpose: Exclude pixels nearest the main diagonal from the calculation.\nValue: Integer number of bin diagonals. Zero retains the main diagonal. One removes it.\nIf omitted: Use the default masking behavior of the snippet extraction routine.\nConditions: Control which near-diagonal pixels are masked inside the snippets. The input matrix and any expected table must be compatible.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-diags"
          }
        },
        {
          "id": "aggregate",
          "label": "Snippet aggregation",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "none",
                "mean",
                "median",
                "std",
                "min",
                "max"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -380,
            "prefix": "--aggregate"
          },
          "doc": "Purpose: Choose the cellwise summary over the feature axis.\nValue: none and mean both compute a NaN-aware mean. median, std, min and max use their corresponding NaN-aware summaries.\nIf omitted: The installed native parser uses none.\nConditions: A cell with no finite observations can remain NaN. --store-snips lets you inspect its denominator.\nExample: median",
          "taffish:cli": {
            "origin": "local",
            "long": "--aggregate"
          }
        },
        {
          "id": "verbose",
          "label": "Progress detail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -370,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Request the command's extra progress or input-reading diagnostics where implemented.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Read stderr as well as the named result. This flag never selects or names an output. Accepted spellings: -v, --verbose.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -360,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read pileup in the NPZ or HDF5. With --store-snips read stack[feature,row,column]. Compare each aggregate cell to its contributing finite snippets. NPZ auto-adds .npz; HDF5 writes the literal output name.",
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
          "label": "Job output files",
          "doc": "Read pileup in the NPZ or HDF5. With --store-snips read stack[feature,row,column]. Compare each aggregate cell to its contributing finite snippets. NPZ auto-adds .npz; HDF5 writes the literal output name.",
          "outputBinding": {
            "glob": [
              "*.npz",
              "*.h5",
              "*.hdf5"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read pileup in the NPZ or HDF5. With --store-snips read stack[feature,row,column]. Compare each aggregate cell to its contributing finite snippets. NPZ auto-adds .npz; HDF5 writes the literal output name."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "features"
              },
              {
                "input": "view"
              },
              {
                "input": "expected"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "flank"
              },
              {
                "input": "features_format"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "out"
              },
              {
                "input": "out_format"
              },
              {
                "input": "store_snips"
              },
              {
                "input": "nproc"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "aggregate"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-features",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "features"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "one-expected",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "expected"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "expected_selector"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-out",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "explicit-layout",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "features_format"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "features_format"
                      },
                      "value": "BED"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "features_format"
                      },
                      "value": "BEDPE"
                    }
                  ]
                }
              ]
            },
            "doc": "The auto branch is unimplemented. Select the input layout explicitly.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "features"
              },
              {
                "input": "view"
              },
              {
                "input": "expected"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "flank"
              },
              {
                "input": "features_format"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "out"
              },
              {
                "input": "out_format"
              },
              {
                "input": "store_snips"
              },
              {
                "input": "nproc"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "aggregate"
              },
              {
                "input": "verbose"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-pileup-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "on-diagonal",
            "label": "Aggregate windows around single intervals",
            "doc": "Supply a BED file and explicitly select BED. Set the flank in bp around each interval center. NPZ contains pileup and, with --store-snips, stack: one window per feature along axis zero. Default aggregate none calculates the NaN-aware mean.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "features_format"
              },
              {
                "input": "flank"
              },
              {
                "input": "store_snips"
              },
              {
                "input": "out"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "features"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "view"
              },
              {
                "input": "expected"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "out_format"
              },
              {
                "input": "nproc"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "aggregate"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "features_format"
              },
              {
                "input": "flank"
              },
              {
                "input": "store_snips"
              },
              {
                "input": "out"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "features"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a BED file and explicitly select BED. Set the flank in bp around each interval center. NPZ contains pileup and, with --store-snips, stack: one window per feature along axis zero. Default aggregate none calculates the NaN-aware mean.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "features_format"
                    },
                    "value": "BED"
                  },
                  {
                    "ref": {
                      "input": "flank"
                    },
                    "value": 10000
                  },
                  {
                    "ref": {
                      "input": "store_snips"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "on.npz"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "features"
                    },
                    "value": {
                      "class": "File",
                      "location": "features.bed"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-on-diagonal",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "features"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "features_format"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "features_format"
                          },
                          "value": "BED"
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
                              "input": "expected"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "expected_selector"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/pileup-bed",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "paired",
            "label": "Aggregate off-diagonal paired windows",
            "doc": "Supply paired intervals within the same view region, select BEDPE and request HDF5. The example retains stack and computes the elementwise NaN-aware median into pileup.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "features_format"
              },
              {
                "input": "out_format"
              },
              {
                "input": "flank"
              },
              {
                "input": "aggregate"
              },
              {
                "input": "store_snips"
              },
              {
                "input": "out"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "features"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "view"
              },
              {
                "input": "expected"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "nproc"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "features_format"
              },
              {
                "input": "out_format"
              },
              {
                "input": "flank"
              },
              {
                "input": "aggregate"
              },
              {
                "input": "store_snips"
              },
              {
                "input": "out"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "features"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply paired intervals within the same view region, select BEDPE and request HDF5. The example retains stack and computes the elementwise NaN-aware median into pileup.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "features_format"
                    },
                    "value": "BEDPE"
                  },
                  {
                    "ref": {
                      "input": "out_format"
                    },
                    "value": "HDF5"
                  },
                  {
                    "ref": {
                      "input": "flank"
                    },
                    "value": 10000
                  },
                  {
                    "ref": {
                      "input": "aggregate"
                    },
                    "value": "median"
                  },
                  {
                    "ref": {
                      "input": "store_snips"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "off.h5"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "features"
                    },
                    "value": {
                      "class": "File",
                      "location": "features.bedpe"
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "features"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "features_format"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "features_format"
                          },
                          "value": "BEDPE"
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
                              "input": "expected"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "expected_selector"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/pileup-offdiag",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "observed-expected",
            "label": "Normalize windows to distance-specific expected signal",
            "doc": "Choose BED for diagonal windows or BEDPE for paired windows and supply the matching cis expected TSV for the map, view and resolution. With the default full-chromosome view this example needs no extra BED view. Inspect the pileup array. Its units are observed divided by expected.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "features_format"
              },
              {
                "input": "expected"
              },
              {
                "input": "flank"
              },
              {
                "input": "out"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "features"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "view"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "out_format"
              },
              {
                "input": "store_snips"
              },
              {
                "input": "nproc"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "aggregate"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "features_format"
              },
              {
                "input": "expected"
              },
              {
                "input": "flank"
              },
              {
                "input": "out"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "features"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose BED for diagonal windows or BEDPE for paired windows and supply the matching cis expected TSV for the map, view and resolution. With the default full-chromosome view this example needs no extra BED view. Inspect the pileup array. Its units are observed divided by expected.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "features_format"
                    },
                    "value": "BEDPE"
                  },
                  {
                    "ref": {
                      "input": "expected"
                    },
                    "value": {
                      "class": "File",
                      "location": "cis.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "flank"
                    },
                    "value": 10000
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "oe.npz"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "features"
                    },
                    "value": {
                      "class": "File",
                      "location": "features.bedpe"
                    }
                  }
                ]
              },
              {
                "key": "pileup-controls",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded pileup controls run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": {
                      "class": "File",
                      "location": "view.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "features_format"
                    },
                    "value": "BEDPE"
                  },
                  {
                    "ref": {
                      "input": "flank"
                    },
                    "value": 10000
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "weight"
                  },
                  {
                    "ref": {
                      "input": "expected_selector"
                    },
                    "value": "/fixtures/cis.tsv::balanced.avg"
                  },
                  {
                    "ref": {
                      "input": "aggregate"
                    },
                    "value": "max"
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "max-pile"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "features"
                    },
                    "value": {
                      "class": "File",
                      "location": "features.bedpe"
                    }
                  }
                ]
              },
              {
                "key": "expected-bed",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded expected bed run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "features_format"
                    },
                    "value": "BED"
                  },
                  {
                    "ref": {
                      "input": "expected"
                    },
                    "value": {
                      "class": "File",
                      "location": "cis.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "flank"
                    },
                    "value": 10000
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "expected-bed.npz"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "features"
                    },
                    "value": {
                      "class": "File",
                      "location": "features.bed"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-observed-expected",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "features"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "expected"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "expected_selector"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/pileup-expected",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/native-extra-01/pileup-controls",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/expected-bed",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read pileup in the NPZ or HDF5. With --store-snips read stack[feature,row,column]. Compare each aggregate cell to its contributing finite snippets. NPZ auto-adds .npz; HDF5 writes the literal output name.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "Read pileup in the NPZ or HDF5. With --store-snips read stack[feature,row,column]. Compare each aggregate cell to its contributing finite snippets. NPZ auto-adds .npz; HDF5 writes the literal output name.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "id": "#random-sample",
      "class": "CommandLineTool",
      "label": "random-sample: Sample a fraction of stored contacts",
      "doc": "Give one fraction and a fresh output .cool. The approximate method makes independent binomial draws. At fraction one, the fixture reproduces all original counts. The output keeps the bin coordinate columns.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "random-sample"
      ],
      "inputs": [
        {
          "id": "in_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the original bin order and pixel values as the source of the operation.\nValue: A staged single-resolution .cool File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: A staged input is read-only. The alternative URI can select an accessible collection inside an HDF5 file.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "out_path",
          "label": "Destination Cooler",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the resulting bin table, pixel counts and HDF5 indexes.\nValue: A new output pathname or a destination file::/group URI, given as one value.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Use a destination separate from the input. A write to an existing root may replace it.\nExample: result.cool"
        },
        {
          "id": "count",
          "label": "Target total contacts",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -480,
            "prefix": "--count"
          },
          "doc": "Purpose: Set the desired total sampled contact count across the whole matrix.\nValue: Nonnegative integer contacts. With --exact this is the target for the sum of pixels/count.\nIf omitted: Use exactly one of the other two target methods.\nConditions: Supply exactly one of --count, --frac and --cis-count. A target above the available total is rejected. Accepted spellings: -c, --count.\nExample: 7",
          "taffish:cli": {
            "origin": "local",
            "long": "--count",
            "short": "-c"
          }
        },
        {
          "id": "cis_count",
          "label": "Target cis contacts",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -470,
            "prefix": "--cis-count"
          },
          "doc": "Purpose: Calculate a genome-wide sampling fraction from a requested cis contact count.\nValue: Nonnegative integer number of within-chromosome contacts.\nIf omitted: Use exactly one of the other two target methods.\nConditions: Give one sampling target. This does not stratify the draw by contact type. If cis metadata is absent, this version sums per-bin raw cis coverage after flooring each half.\nExample: 12",
          "taffish:cli": {
            "origin": "local",
            "long": "--cis-count"
          }
        },
        {
          "id": "frac",
          "label": "Target sampling fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -460,
            "prefix": "--frac"
          },
          "doc": "Purpose: Sample the specified proportion of stored contacts.\nValue: Numeric fraction from zero to one. The approximate branch uses binomial draws; exact mode rounds the scaled whole-matrix total.\nIf omitted: Use exactly one of the other two target methods.\nConditions: Give exactly one target. Inspect the resulting count sum, independently of the number of nonempty pixels. Accepted spellings: -f, --frac.\nExample: 0.5",
          "taffish:cli": {
            "origin": "local",
            "long": "--frac",
            "short": "-f"
          }
        },
        {
          "id": "exact",
          "label": "Exact total draw",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--exact"
          },
          "doc": "Purpose: Load the complete pixel table and draw the requested total without replacement.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Requires memory for the full pixel table. A cis target determines a total, not a fixed number of cis reads. Bin annotation columns are preserved in the exact branch.\nExample: Enable --exact with --count 7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--exact"
          }
        },
        {
          "id": "nproc",
          "label": "Worker processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -440,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Split supported parts of this calculation across worker processes.\nValue: Integer worker count. A value of 1 uses serial processing.\nIf omitted: The installed native parser uses 1.\nConditions: Choose a count supported by the runtime. Exact random sampling loads the whole pixel table irrespective of chunk settings. Accepted spellings: --nproc, -p.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "chunksize",
          "label": "Pixel records per chunk",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -430,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Set the amount of sparse matrix data processed in a block.\nValue: Positive integer number of pixel records.\nIf omitted: The installed native parser uses 10000000.\nConditions: Larger chunks increase peak working space. This setting does not change the bin width.\nExample: 3000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -420,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read pixels/count and its sum in the destination HDF5 group. Nonempty pixels and sampled contacts are different counts. Approximate sampling keeps bin coordinates; the exact branch copies additional bin columns.",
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
          "label": "Job output files",
          "doc": "Read pixels/count and its sum in the destination HDF5 group. Nonempty pixels and sampled contacts are different counts. Approximate sampling keeps bin coordinates; the exact branch copies additional bin columns.",
          "outputBinding": {
            "glob": [
              "*.cool",
              "*.mcool"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read pixels/count and its sum in the destination HDF5 group. Nonempty pixels and sampled contacts are different counts. Approximate sampling keeps bin coordinates; the exact branch copies additional bin columns."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "in_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "out_path"
              },
              {
                "input": "count"
              },
              {
                "input": "cis_count"
              },
              {
                "input": "frac"
              },
              {
                "input": "exact"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-in-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "in_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-in-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "in_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-out-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out_path"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "one-target",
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
                        "input": "count"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cis_count"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "frac"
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
                        "input": "cis_count"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "count"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "frac"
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
                        "input": "frac"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "count"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cis_count"
                        }
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Choose exactly one sampling target.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "nonnegative-count",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "count"
              },
              "value": 0
            },
            "doc": "Use a nonnegative target.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
                    "input": "count"
                  }
                }
              ]
            }
          },
          {
            "key": "nonnegative-cis-count",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "cis_count"
              },
              "value": 0
            },
            "doc": "Use a nonnegative target.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
                    "input": "cis_count"
                  }
                }
              ]
            }
          },
          {
            "key": "nonnegative-frac",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "frac"
              },
              "value": 0
            },
            "doc": "Use a nonnegative target.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
                    "input": "frac"
                  }
                }
              ]
            }
          },
          {
            "key": "fraction-limit",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "frac"
              },
              "value": 1
            },
            "doc": "Use a sampling fraction no greater than one.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
                    "input": "frac"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "in_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "out_path"
              },
              {
                "input": "count"
              },
              {
                "input": "cis_count"
              },
              {
                "input": "frac"
              },
              {
                "input": "exact"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-random-sample-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "fraction",
            "label": "Sample a fraction of stored contacts",
            "doc": "Give one fraction and a fresh output .cool. The approximate method makes independent binomial draws. At fraction one, the fixture reproduces all original counts. The output keeps the bin coordinate columns.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "frac"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "count"
              },
              {
                "input": "cis_count"
              },
              {
                "input": "exact"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "frac"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give one fraction and a fresh output .cool. The approximate method makes independent binomial draws. At fraction one, the fixture reproduces all original counts. The output keeps the bin coordinate columns.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "frac"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampling.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "fraction.cool"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fraction",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "frac"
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
                              "input": "exact"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "exact"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/approx-frac",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "approx-count",
            "label": "Target an approximate number of contacts",
            "doc": "Use --count for a genome-wide target. The approximate method uses the requested fraction in binomial draws and can return a different total. Inspect pixels/count rather than counting populated cells.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "count"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "nproc"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "cis_count"
              },
              {
                "input": "frac"
              },
              {
                "input": "exact"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "count"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "nproc"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --count for a genome-wide target. The approximate method uses the requested fraction in binomial draws and can return a different total. Inspect pixels/count rather than counting populated cells.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "count"
                    },
                    "value": 12
                  },
                  {
                    "ref": {
                      "input": "chunksize"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampling.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "approx-count.cool"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-approx-count",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "count"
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
                              "input": "exact"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "exact"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/modes-01/sample-approx-count",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "exact-fraction",
            "label": "Draw an exact fraction of contacts",
            "doc": "Choose a fraction and --exact to sample without replacement. The grid is preserved and the total is rounded to the nearest integer using NumPy rounding. On a sum of 25 the half-size example contains 12 contacts.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "frac"
              },
              {
                "input": "exact"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "count"
              },
              {
                "input": "cis_count"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "frac"
              },
              {
                "input": "exact"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a fraction and --exact to sample without replacement. The grid is preserved and the total is rounded to the nearest integer using NumPy rounding. On a sum of 25 the half-size example contains 12 contacts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "frac"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "exact"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampling.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "exact-frac.cool"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-exact-fraction",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "frac"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "exact"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "exact"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/modes-01/sample-exact-frac",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "count",
            "label": "Draw an exact total number of contacts",
            "doc": "Set --count with --exact. The full pixel table is loaded and sampled without replacement. Verify the sum of pixels/count; individual pixel values are random. This branch preserves additional bin columns.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "count"
              },
              {
                "input": "exact"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "cis_count"
              },
              {
                "input": "frac"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "count"
              },
              {
                "input": "exact"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set --count with --exact. The full pixel table is loaded and sampled without replacement. Verify the sum of pixels/count; individual pixel values are random. This branch preserves additional bin columns.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "count"
                    },
                    "value": 7
                  },
                  {
                    "ref": {
                      "input": "exact"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampling.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "count.cool"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-count",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "count"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "exact"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "exact"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/exact-count",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "cis-target",
            "label": "Scale the genome-wide draw to a cis target",
            "doc": "Use --cis-count to infer a genome-wide sampling fraction. Even with --exact the fixed size applies to the total draw. The cis subtotal in the output can vary. See the coverage columns and cis attribute when checking the denominator.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cis_count"
              },
              {
                "input": "exact"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "count"
              },
              {
                "input": "frac"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cis_count"
              },
              {
                "input": "exact"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --cis-count to infer a genome-wide sampling fraction. Even with --exact the fixed size applies to the total draw. The cis subtotal in the output can vary. See the coverage columns and cis attribute when checking the denominator.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cis_count"
                    },
                    "value": 12
                  },
                  {
                    "ref": {
                      "input": "exact"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampling.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "ciscount.cool"
                  }
                ]
              },
              {
                "key": "use-saved-cis",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded use saved cis run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cis_count"
                    },
                    "value": 12
                  },
                  {
                    "ref": {
                      "input": "exact"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "saved-total.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "with-total.cool"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cis-target",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cis_count"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/exact-cis",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/modes-01/use-saved-cis",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read pixels/count and its sum in the destination HDF5 group. Nonempty pixels and sampled contacts are different counts. Approximate sampling keeps bin coordinates; the exact branch copies additional bin columns.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "Read pixels/count and its sum in the destination HDF5 group. Nonempty pixels and sampled contacts are different counts. Approximate sampling keeps bin coordinates; the exact branch copies additional bin columns.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "id": "#rearrange",
      "class": "CommandLineTool",
      "label": "rearrange: Reorder and orient chromosome segments",
      "doc": "Give a BED-like view in the intended output order and a separate output path. In the example the strand column reverses chr2 before chr1 and new_chrom joins both into combined. Inspect output bins and remapped pixels.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "rearrange"
      ],
      "inputs": [
        {
          "id": "in_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the original bin order and pixel values as the source of the operation.\nValue: A staged single-resolution .cool File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: A staged input is read-only. The alternative URI can select an accessible collection inside an HDF5 file.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "out_path",
          "label": "Destination Cooler",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the resulting bin table, pixel counts and HDF5 indexes.\nValue: A new output pathname or a destination file::/group URI, given as one value.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Use a destination separate from the input. A write to an existing root may replace it.\nExample: result.cool"
        },
        {
          "id": "view",
          "label": "Rearrangement view",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -480,
            "prefix": "--view",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the source segments, output order and orientation.\nValue: A BED-like view file with chrom, start, end, name and optional target and orientation columns.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Headerless rows use fixed column order. For the tested headered form include new_chrom and strand or supply the actual column names. Regions must be compatible with the source grid.\nExample: order.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--view"
          }
        },
        {
          "id": "new_chrom_col",
          "label": "New chromosome column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -470,
            "prefix": "--new-chrom-col",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read output chromosome names from this column of the view.\nValue: A case-sensitive column name in a headered view File.\nIf omitted: Look for new_chrom; missing values use chrom. See the header requirements for this view.\nConditions: A custom name must exist in the header. Missing entries fall back to the original chromosome.\nExample: target",
          "taffish:cli": {
            "origin": "local",
            "long": "--new-chrom-col"
          }
        },
        {
          "id": "orientation_col",
          "label": "Orientation column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -460,
            "prefix": "--orientation-col",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the view field containing + or - for each source segment.\nValue: A case-sensitive header column name.\nIf omitted: Look for strand; missing orientation values use +.\nConditions: A minus reverses bin order inside that segment. Missing entries take forward orientation.\nExample: orient",
          "taffish:cli": {
            "origin": "local",
            "long": "--orientation-col"
          }
        },
        {
          "id": "assembly",
          "label": "Output assembly label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--assembly",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the assembly metadata stored in the rearranged collection.\nValue: A text assembly identifier.\nIf omitted: Use the source assembly metadata when available.\nConditions: This labels the output and does not transform coordinates or fetch a reference.\nExample: synthetic",
          "taffish:cli": {
            "origin": "local",
            "long": "--assembly"
          }
        },
        {
          "id": "chunksize",
          "label": "Pixel records per chunk",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -440,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Set the amount of sparse matrix data processed in a block.\nValue: Positive integer number of pixel records.\nIf omitted: The installed native parser uses 10000000.\nConditions: Larger chunks increase peak working space. This setting does not change the bin width.\nExample: 3000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize"
          }
        },
        {
          "id": "mode",
          "label": "Output file mode",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "w",
                "a"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -430,
            "prefix": "--mode"
          },
          "doc": "Purpose: Choose how the destination HDF5 file is opened.\nValue: w writes the destination; a appends a collection at a supplied path or group.\nIf omitted: The installed native parser uses w.\nConditions: Choose a distinct destination. Using w on an existing file can replace its contents.\nExample: a",
          "taffish:cli": {
            "origin": "local",
            "long": "--mode"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -420,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read the new chroms/bins and remapped pixel IDs in the destination file or selected HDF5 group. Named output and input must refer to distinct data for these examples.",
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
          "label": "Job output files",
          "doc": "Read the new chroms/bins and remapped pixel IDs in the destination file or selected HDF5 group. Named output and input must refer to distinct data for these examples.",
          "outputBinding": {
            "glob": [
              "*.cool",
              "*.mcool"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read the new chroms/bins and remapped pixel IDs in the destination file or selected HDF5 group. Named output and input must refer to distinct data for these examples."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "in_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "out_path"
              },
              {
                "input": "view"
              },
              {
                "input": "new_chrom_col"
              },
              {
                "input": "orientation_col"
              },
              {
                "input": "assembly"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mode"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-in-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "in_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-in-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "in_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-out-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out_path"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-view",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "view"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "in_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "out_path"
              },
              {
                "input": "view"
              },
              {
                "input": "new_chrom_col"
              },
              {
                "input": "orientation_col"
              },
              {
                "input": "assembly"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mode"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-rearrange-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "new-file",
            "label": "Reorder and orient chromosome segments",
            "doc": "Give a BED-like view in the intended output order and a separate output path. In the example the strand column reverses chr2 before chr1 and new_chrom joins both into combined. Inspect output bins and remapped pixels.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "view"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "new_chrom_col"
              },
              {
                "input": "orientation_col"
              },
              {
                "input": "assembly"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mode"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "view"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a BED-like view in the intended output order and a separate output path. In the example the strand column reverses chr2 before chr1 and new_chrom joins both into combined. Inspect output bins and remapped pixels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": {
                      "class": "File",
                      "location": "order.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "reordered.cool"
                  }
                ]
              },
              {
                "key": "explicit-write",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded explicit write run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "w"
                  },
                  {
                    "ref": {
                      "input": "chunksize"
                    },
                    "value": 12000
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": {
                      "class": "File",
                      "location": "order.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "explicit-w.cool"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-new-file",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "view"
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
                              "input": "mode"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "w"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/rearrange",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/variants-01/explicit-write",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "group",
            "label": "Append a rearranged collection to a named group",
            "doc": "Choose mode a, a new HDF5 group and a headered view. The example reads target and orient columns and labels the output assembly synthetic. Inspect /new, its coordinates and assembly metadata.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              },
              {
                "input": "assembly"
              },
              {
                "input": "view"
              },
              {
                "input": "new_chrom_col"
              },
              {
                "input": "orientation_col"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "mode"
              },
              {
                "input": "assembly"
              },
              {
                "input": "view"
              },
              {
                "input": "new_chrom_col"
              },
              {
                "input": "orientation_col"
              },
              {
                "input": "in_path"
              },
              {
                "input": "out_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose mode a, a new HDF5 group and a headered view. The example reads target and orient columns and labels the output assembly synthetic. Inspect /new, its coordinates and assembly metadata.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "a"
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": "synthetic"
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom-order.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "new_chrom_col"
                    },
                    "value": "target"
                  },
                  {
                    "ref": {
                      "input": "orientation_col"
                    },
                    "value": "orient"
                  },
                  {
                    "ref": {
                      "input": "in_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "reordered-groups.cool::/new"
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "view"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "a"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/rearrange-columns",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read the new chroms/bins and remapped pixel IDs in the destination file or selected HDF5 group. Named output and input must refer to distinct data for these examples.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "Read the new chroms/bins and remapped pixel IDs in the destination file or selected HDF5 group. Named output and input must refer to distinct data for these examples.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
      "id": "#saddle",
      "class": "CommandLineTool",
      "label": "saddle: Aggregate within-chromosome enrichment by track bins",
      "doc": "Provide a balanced matrix, binned track, matching cis expected and one pair of quantile or numeric track limits. The NPZ contains mean observed/expected saddledata and valid pair counts saddlecounts. --strength adds a profile. A digitized TSV and requested images are separate files.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "saddle"
      ],
      "inputs": [
        {
          "id": "cool_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the stored bins and upper-triangular pixel counts for this calculation.\nValue: A staged root Cooler HDF5 File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Use the alternate literal URI for a named group. The input must have the grid and weights required by the chosen calculation.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "track_path",
          "label": "Saddle track file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign each bin a numerical compartment or ordering value.\nValue: A staged headered bedGraph-style File with chrom, start, end and default signal E1.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: The track must line up with the cooler grid. Use the literal selector to change the value column.\nExample: track.tsv"
        },
        {
          "id": "track_selector",
          "label": "Saddle track and column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 21,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a named numeric field for binning the saddle track.\nValue: One backend-visible path::column-name word.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: A header with chrom, start, end and the named value is required.\nExample: /fixtures/track.tsv::E1"
        },
        {
          "id": "expected_path",
          "label": "Expected signal table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 30,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the reference expectation used to normalize or score contact pixels.\nValue: A staged headered expected TSV with its default balanced.avg column.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Match matrix resolution, contact type, and view region names. For a different signal column supply the selector instead.\nExample: cis.tsv"
        },
        {
          "id": "expected_selector",
          "label": "Expected table and column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 31,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read a specific named expectation from a backend-visible TSV.\nValue: One path::column-name string.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The named numeric column must be present and compatible with the requested contact type.\nExample: /fixtures/cis.tsv::balanced.avg"
        },
        {
          "id": "contact_type",
          "label": "Contact subset",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "cis",
                "trans"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -470,
            "prefix": "--contact-type"
          },
          "doc": "Purpose: Choose within-chromosome or between-chromosome contact pairs.\nValue: cis for distance-dependent expectations or trans for between-region rectangles.\nIf omitted: The installed native parser uses cis.\nConditions: Use the matching expected table. Cis distance limits have no effect in trans mode. Accepted spellings: -t, --contact-type.\nExample: trans",
          "taffish:cli": {
            "origin": "local",
            "long": "--contact-type",
            "short": "-t"
          }
        },
        {
          "id": "min_dist",
          "label": "Minimum cis distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -460,
            "prefix": "--min-dist"
          },
          "doc": "Purpose: Exclude close cis pixels before bin-pair aggregation.\nValue: Lower separation in bp; a negative value selects the native minimum of three diagonals.\nIf omitted: The installed native parser uses -1.\nConditions: Cis only. Positive values are rounded up to a bin separation.\nExample: 20000",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-dist"
          }
        },
        {
          "id": "max_dist",
          "label": "Maximum cis distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--max-dist"
          },
          "doc": "Purpose: Exclude cis observations above a separation cutoff.\nValue: Upper separation in bp; a negative value disables the upper bound.\nIf omitted: The installed native parser uses -1.\nConditions: Cis only. A nonnegative value is rounded down to whole bins.\nExample: 150000",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-dist"
          }
        },
        {
          "id": "n_bins",
          "label": "Number of track bins",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -440,
            "prefix": "--n-bins"
          },
          "doc": "Purpose: Set the number of interior bins used to digitize the signal.\nValue: Positive integer. Matrices also have two outlier bins, one at either end.\nIf omitted: The installed native parser uses 50.\nConditions: Inspect binedges and saddlecounts because some cells can have zero contributing pixels. Accepted spellings: -n, --n-bins.\nExample: 5",
          "taffish:cli": {
            "origin": "local",
            "long": "--n-bins",
            "short": "-n"
          }
        },
        {
          "id": "vrange",
          "label": "Track value limits",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -430,
            "prefix": "--vrange"
          },
          "doc": "Purpose: Divide the interval between two signal values into evenly spaced bins.\nValue: Two numbers in lower, upper order, sent as separate values after --vrange.\nIf omitted: Supply the other range pair. With neither pair this release rejects the saddle calculation.\nConditions: Choose exactly one of this pair or --qrange. Use ordered endpoints with nonzero extent for an informative result.\nExample: [-1, 1]",
          "taffish:cli": {
            "origin": "local",
            "long": "--vrange"
          }
        },
        {
          "id": "qrange",
          "label": "Track quantile limits",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -420,
            "prefix": "--qrange"
          },
          "doc": "Purpose: Choose track percentile endpoints and divide the distribution into quantile bins.\nValue: Two numeric quantiles from 0 to 1 in lower, upper order.\nIf omitted: Supply the other range pair. With neither pair this release rejects the saddle calculation.\nConditions: Choose exactly one of --vrange or --qrange. Values beyond the cutoffs go to outer bins.\nExample: [0.05, 0.95]",
          "taffish:cli": {
            "origin": "local",
            "long": "--qrange"
          }
        },
        {
          "id": "clr_weight_name",
          "label": "Balancing column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -410,
            "prefix": "--clr-weight-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the per-bin balancing multipliers used for this calculation.\nValue: A case-sensitive name in the input HDF5 bins table.\nIf omitted: The installed native parser uses weight.\nConditions: Use a valid balancing column for this operation. The demonstrated inputs have finite per-bin weights.\nExample: weight",
          "taffish:cli": {
            "origin": "local",
            "long": "--clr-weight-name"
          }
        },
        {
          "id": "strength",
          "label": "Saddle strength",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -400,
            "prefix": "--strength"
          },
          "doc": "Purpose: Add the compartment strength profile to the numeric archive.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Read saddle_strength in the NPZ. The stored profile drops its two outlier positions.\nExample: Enable --strength.",
          "taffish:cli": {
            "origin": "local",
            "long": "--strength"
          }
        },
        {
          "id": "no_strength",
          "label": "Suppress strength profile",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -399,
            "prefix": "--no-strength"
          },
          "doc": "Purpose: Select the native negative switch for the optional saddle strength array.\nValue: A no-value switch.\nIf omitted: Follow --strength if supplied; otherwise no strength array is written.\nConditions: The field is emitted after --strength in this form. The last switch wins when both are emitted.\nExample: Enable --no-strength.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-strength"
          }
        },
        {
          "id": "view",
          "label": "Analysis regions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -390,
            "prefix": "--view",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the regions and their order for the calculation.\nValue: A three- or four-column BED File: chrom, zero-based start, exclusive end and optional name.\nIf omitted: Use the full chromosomes from the selected input matrix.\nConditions: Use a valid sorted view compatible with the matrix. Region names must also match any expected table. --regions is a deprecated spelling where the parser lists it. Accepted spellings: --view, --regions.\nExample: view.bed",
          "taffish:cli": {
            "origin": "local",
            "long": "--view"
          }
        },
        {
          "id": "out_prefix",
          "label": "Result filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -380,
            "prefix": "--out-prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the base of the companion output filenames.\nValue: One writable path prefix without a required extension.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Writes prefix.saddledump.npz and prefix.digitized.tsv, plus the chosen figure extensions. Accepted spellings: -o, --out-prefix.\nExample: result",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-prefix",
            "short": "-o"
          }
        },
        {
          "id": "fig",
          "label": "Figure format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "png",
                "jpg",
                "svg",
                "pdf",
                "ps",
                "eps"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -370,
            "prefix": "--fig"
          },
          "doc": "Purpose: Render the saddle plot and write it with the selected extension.\nValue: png and jpg are raster images, svg/pdf/ps/eps are vector formats.\nIf omitted: No figure of this occurrence is requested. Other supplied --fig slots still apply.\nConditions: Figures require a working plotting backend. Each distinct format is written as prefix.<format>; a repeated identical format writes the same path.\nExample: png",
          "taffish:cli": {
            "origin": "local",
            "long": "--fig"
          }
        },
        {
          "id": "fig_2",
          "label": "Figure format 2",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "png",
                "jpg",
                "svg",
                "pdf",
                "ps",
                "eps"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -369,
            "prefix": "--fig"
          },
          "doc": "Purpose: Write another figure format in the requested order.\nValue: png and jpg are raster images, svg/pdf/ps/eps are vector formats.\nIf omitted: No figure of this occurrence is requested. Other supplied --fig slots still apply.\nConditions: Figures require a working plotting backend. Each distinct format is written as prefix.<format>; a repeated identical format writes the same path.\nExample: jpg",
          "taffish:cli": {
            "origin": "local",
            "long": "--fig"
          }
        },
        {
          "id": "fig_3",
          "label": "Figure format 3",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "png",
                "jpg",
                "svg",
                "pdf",
                "ps",
                "eps"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -368,
            "prefix": "--fig"
          },
          "doc": "Purpose: Write another figure format in the requested order.\nValue: png and jpg are raster images, svg/pdf/ps/eps are vector formats.\nIf omitted: No figure of this occurrence is requested. Other supplied --fig slots still apply.\nConditions: Figures require a working plotting backend. Each distinct format is written as prefix.<format>; a repeated identical format writes the same path.\nExample: svg",
          "taffish:cli": {
            "origin": "local",
            "long": "--fig"
          }
        },
        {
          "id": "fig_4",
          "label": "Figure format 4",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "png",
                "jpg",
                "svg",
                "pdf",
                "ps",
                "eps"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -367,
            "prefix": "--fig"
          },
          "doc": "Purpose: Write another figure format in the requested order.\nValue: png and jpg are raster images, svg/pdf/ps/eps are vector formats.\nIf omitted: No figure of this occurrence is requested. Other supplied --fig slots still apply.\nConditions: Figures require a working plotting backend. Each distinct format is written as prefix.<format>; a repeated identical format writes the same path.\nExample: pdf",
          "taffish:cli": {
            "origin": "local",
            "long": "--fig"
          }
        },
        {
          "id": "fig_5",
          "label": "Figure format 5",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "png",
                "jpg",
                "svg",
                "pdf",
                "ps",
                "eps"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -366,
            "prefix": "--fig"
          },
          "doc": "Purpose: Write another figure format in the requested order.\nValue: png and jpg are raster images, svg/pdf/ps/eps are vector formats.\nIf omitted: No figure of this occurrence is requested. Other supplied --fig slots still apply.\nConditions: Figures require a working plotting backend. Each distinct format is written as prefix.<format>; a repeated identical format writes the same path.\nExample: ps",
          "taffish:cli": {
            "origin": "local",
            "long": "--fig"
          }
        },
        {
          "id": "fig_6",
          "label": "Figure format 6",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "png",
                "jpg",
                "svg",
                "pdf",
                "ps",
                "eps"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -365,
            "prefix": "--fig"
          },
          "doc": "Purpose: Write another figure format in the requested order.\nValue: png and jpg are raster images, svg/pdf/ps/eps are vector formats.\nIf omitted: No figure of this occurrence is requested. Other supplied --fig slots still apply.\nConditions: Figures require a working plotting backend. Each distinct format is written as prefix.<format>; a repeated identical format writes the same path.\nExample: eps",
          "taffish:cli": {
            "origin": "local",
            "long": "--fig"
          }
        },
        {
          "id": "scale",
          "label": "Color scale",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "linear",
                "log"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -360,
            "prefix": "--scale"
          },
          "doc": "Purpose: Select the mapping from observed/expected enrichment to heatmap colors.\nValue: linear for equal absolute steps, log for multiplicative steps.\nIf omitted: The installed native parser uses log.\nConditions: Affects figures. Logarithmic color scales require positive limits.\nExample: linear",
          "taffish:cli": {
            "origin": "local",
            "long": "--scale"
          }
        },
        {
          "id": "cmap",
          "label": "Heatmap colors",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -350,
            "prefix": "--cmap",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the registered Matplotlib colormap used in the saddle image.\nValue: One installed colormap name.\nIf omitted: The installed native parser uses coolwarm.\nConditions: Affects figures; the numerical NPZ and digitized TSV are written before rendering.\nExample: viridis",
          "taffish:cli": {
            "origin": "local",
            "long": "--cmap"
          }
        },
        {
          "id": "vmin",
          "label": "Lower color limit",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -340,
            "prefix": "--vmin"
          },
          "doc": "Purpose: Set the lower displayed enrichment value for the colorbar.\nValue: A numeric value in untransformed observed/expected units.\nIf omitted: The installed native parser uses 0.5.\nConditions: Use positive limits for a log color scale and keep the lower limit below the upper one.\nExample: 0.4",
          "taffish:cli": {
            "origin": "local",
            "long": "--vmin"
          }
        },
        {
          "id": "vmax",
          "label": "Upper color limit",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -330,
            "prefix": "--vmax"
          },
          "doc": "Purpose: Set the upper displayed enrichment value for the colorbar.\nValue: A numeric value in untransformed observed/expected units.\nIf omitted: The installed native parser uses 2.\nConditions: Keep it above the lower color limit. Affects the figure, not the archive.\nExample: 1.8",
          "taffish:cli": {
            "origin": "local",
            "long": "--vmax"
          }
        },
        {
          "id": "hist_color",
          "label": "Histogram bar color",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -320,
            "prefix": "--hist-color",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the bar face color in the plotted track histogram.\nValue: One Matplotlib color name or color specification.\nIf omitted: Use the built-in green bar color.\nConditions: This is read only when a figure is requested.\nExample: teal",
          "taffish:cli": {
            "origin": "local",
            "long": "--hist-color"
          }
        },
        {
          "id": "verbose",
          "label": "Progress detail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -310,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Request the command's extra progress or input-reading diagnostics where implemented.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: Read stderr as well as the named result. This flag never selects or names an output. Accepted spellings: -v, --verbose.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -300,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read saddledata and saddlecounts in prefix.saddledump.npz; binedges, digitized.tsv and optional saddle_strength identify the grouping. Two additional rows/columns represent outliers. A cell with no valid pairs may be NaN. Figures use prefix.<format>.",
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
          "label": "Job output files",
          "doc": "Read saddledata and saddlecounts in prefix.saddledump.npz; binedges, digitized.tsv and optional saddle_strength identify the grouping. Two additional rows/columns represent outliers. A cell with no valid pairs may be NaN. Figures use prefix.<format>.",
          "outputBinding": {
            "glob": [
              "*.saddledump.npz",
              "*.digitized.tsv",
              "*.png",
              "*.jpg",
              "*.svg",
              "*.pdf",
              "*.ps",
              "*.eps"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read saddledata and saddlecounts in prefix.saddledump.npz; binedges, digitized.tsv and optional saddle_strength identify the grouping. Two additional rows/columns represent outliers. A cell with no valid pairs may be NaN. Figures use prefix.<format>."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Six ordered --fig slots cover every distinct format. Further repetitions of the same format need a manual invocation and write the same filename."
        ],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "track_path"
              },
              {
                "input": "track_selector"
              },
              {
                "input": "expected_path"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "contact_type"
              },
              {
                "input": "min_dist"
              },
              {
                "input": "max_dist"
              },
              {
                "input": "n_bins"
              },
              {
                "input": "vrange"
              },
              {
                "input": "qrange"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "strength"
              },
              {
                "input": "no_strength"
              },
              {
                "input": "view"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "fig"
              },
              {
                "input": "fig_2"
              },
              {
                "input": "fig_3"
              },
              {
                "input": "fig_4"
              },
              {
                "input": "fig_5"
              },
              {
                "input": "fig_6"
              },
              {
                "input": "scale"
              },
              {
                "input": "cmap"
              },
              {
                "input": "vmin"
              },
              {
                "input": "vmax"
              },
              {
                "input": "hist_color"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "one-track-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "track_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "track_selector"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-track-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "track_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "track_selector"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "one-expected-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "expected_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "expected_selector"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-expected-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "expected_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "expected_selector"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-out-prefix",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out_prefix"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "one-range",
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
                        "input": "qrange"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "vrange"
                        }
                      }
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "qrange"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "vrange"
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Choose a single quantile or numerical range.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "qrange-pair",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "qrange"
              },
              "min": 2,
              "max": 2
            },
            "doc": "Pass both bounds in their native order.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "qrange"
              }
            }
          },
          {
            "key": "vrange-pair",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "vrange"
              },
              "min": 2,
              "max": 2
            },
            "doc": "Pass both bounds in their native order.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "vrange"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read this command's help",
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "track_path"
              },
              {
                "input": "track_selector"
              },
              {
                "input": "expected_path"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "contact_type"
              },
              {
                "input": "min_dist"
              },
              {
                "input": "max_dist"
              },
              {
                "input": "n_bins"
              },
              {
                "input": "vrange"
              },
              {
                "input": "qrange"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "strength"
              },
              {
                "input": "no_strength"
              },
              {
                "input": "view"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "fig"
              },
              {
                "input": "fig_2"
              },
              {
                "input": "fig_3"
              },
              {
                "input": "fig_4"
              },
              {
                "input": "fig_5"
              },
              {
                "input": "fig_6"
              },
              {
                "input": "scale"
              },
              {
                "input": "cmap"
              },
              {
                "input": "vmin"
              },
              {
                "input": "vmax"
              },
              {
                "input": "hist_color"
              },
              {
                "input": "verbose"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-saddle-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "cis",
            "label": "Aggregate within-chromosome enrichment by track bins",
            "doc": "Provide a balanced matrix, binned track, matching cis expected and one pair of quantile or numeric track limits. The NPZ contains mean observed/expected saddledata and valid pair counts saddlecounts. --strength adds a profile. A digitized TSV and requested images are separate files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "qrange"
              },
              {
                "input": "n_bins"
              },
              {
                "input": "strength"
              },
              {
                "input": "fig"
              },
              {
                "input": "fig_2"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "track_path"
              },
              {
                "input": "expected_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "track_selector"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "contact_type"
              },
              {
                "input": "min_dist"
              },
              {
                "input": "max_dist"
              },
              {
                "input": "vrange"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "no_strength"
              },
              {
                "input": "view"
              },
              {
                "input": "fig_3"
              },
              {
                "input": "fig_4"
              },
              {
                "input": "fig_5"
              },
              {
                "input": "fig_6"
              },
              {
                "input": "scale"
              },
              {
                "input": "cmap"
              },
              {
                "input": "vmin"
              },
              {
                "input": "vmax"
              },
              {
                "input": "hist_color"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "qrange"
              },
              {
                "input": "n_bins"
              },
              {
                "input": "strength"
              },
              {
                "input": "fig"
              },
              {
                "input": "fig_2"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "track_path"
              },
              {
                "input": "expected_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a balanced matrix, binned track, matching cis expected and one pair of quantile or numeric track limits. The NPZ contains mean observed/expected saddledata and valid pair counts saddlecounts. --strength adds a profile. A digitized TSV and requested images are separate files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "qrange"
                    },
                    "value": [
                      0.05,
                      0.95
                    ]
                  },
                  {
                    "ref": {
                      "input": "n_bins"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "strength"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fig"
                    },
                    "value": "png"
                  },
                  {
                    "ref": {
                      "input": "fig_2"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "saddlecis"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "track_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "track.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "cis.tsv"
                    }
                  }
                ]
              },
              {
                "key": "saddle-plot-controls",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded saddle plot controls run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": {
                      "class": "File",
                      "location": "view.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "weight"
                  },
                  {
                    "ref": {
                      "input": "qrange"
                    },
                    "value": [
                      0.1,
                      0.9
                    ]
                  },
                  {
                    "ref": {
                      "input": "min_dist"
                    },
                    "value": 20000
                  },
                  {
                    "ref": {
                      "input": "max_dist"
                    },
                    "value": 150000
                  },
                  {
                    "ref": {
                      "input": "n_bins"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "no_strength"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fig"
                    },
                    "value": "pdf"
                  },
                  {
                    "ref": {
                      "input": "scale"
                    },
                    "value": "linear"
                  },
                  {
                    "ref": {
                      "input": "cmap"
                    },
                    "value": "viridis"
                  },
                  {
                    "ref": {
                      "input": "vmin"
                    },
                    "value": 0.4
                  },
                  {
                    "ref": {
                      "input": "vmax"
                    },
                    "value": 1.8
                  },
                  {
                    "ref": {
                      "input": "hist_color"
                    },
                    "value": "teal"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "control"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "track_selector"
                    },
                    "value": "/fixtures/track.tsv::E1"
                  },
                  {
                    "ref": {
                      "input": "expected_selector"
                    },
                    "value": "/fixtures/cis.tsv::balanced.avg"
                  }
                ]
              },
              {
                "key": "saddle-formats",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded saddle formats run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "qrange"
                    },
                    "value": [
                      0.05,
                      0.95
                    ]
                  },
                  {
                    "ref": {
                      "input": "n_bins"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "fig"
                    },
                    "value": "png"
                  },
                  {
                    "ref": {
                      "input": "fig_2"
                    },
                    "value": "jpg"
                  },
                  {
                    "ref": {
                      "input": "fig_3"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "fig_4"
                    },
                    "value": "pdf"
                  },
                  {
                    "ref": {
                      "input": "fig_5"
                    },
                    "value": "ps"
                  },
                  {
                    "ref": {
                      "input": "fig_6"
                    },
                    "value": "eps"
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "formats"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "track_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "track.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "cis.tsv"
                    }
                  }
                ]
              },
              {
                "key": "saddle-cis-values",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded saddle cis values run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vrange"
                    },
                    "value": [
                      -1.0,
                      1.0
                    ]
                  },
                  {
                    "ref": {
                      "input": "n_bins"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "cis-values"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "track_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "track.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "cis.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cis",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "track_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "track_selector"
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
                            "input": "expected_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "expected_selector"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_prefix"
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
                              "input": "contact_type"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "contact_type"
                            },
                            "value": "trans"
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/saddle-cis",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/native-extra-01/saddle-plot-controls",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/special-01/saddle-formats",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/modes-01/saddle-cis-values",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "trans",
            "label": "Aggregate between-chromosome enrichment by track value",
            "doc": "Provide a matching trans expected TSV, choose trans and pass two numerical track endpoints or quantiles. Inspect saddlecounts as well as saddledata. Empty cells may contain NaN; distance limits do not select trans pairs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "contact_type"
              },
              {
                "input": "vrange"
              },
              {
                "input": "n_bins"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "track_path"
              },
              {
                "input": "expected_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "track_selector"
              },
              {
                "input": "expected_selector"
              },
              {
                "input": "min_dist"
              },
              {
                "input": "max_dist"
              },
              {
                "input": "qrange"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "strength"
              },
              {
                "input": "no_strength"
              },
              {
                "input": "view"
              },
              {
                "input": "fig"
              },
              {
                "input": "fig_2"
              },
              {
                "input": "fig_3"
              },
              {
                "input": "fig_4"
              },
              {
                "input": "fig_5"
              },
              {
                "input": "fig_6"
              },
              {
                "input": "scale"
              },
              {
                "input": "cmap"
              },
              {
                "input": "vmin"
              },
              {
                "input": "vmax"
              },
              {
                "input": "hist_color"
              },
              {
                "input": "verbose"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "contact_type"
              },
              {
                "input": "vrange"
              },
              {
                "input": "n_bins"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "track_path"
              },
              {
                "input": "expected_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a matching trans expected TSV, choose trans and pass two numerical track endpoints or quantiles. Inspect saddlecounts as well as saddledata. Empty cells may contain NaN; distance limits do not select trans pairs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "contact_type"
                    },
                    "value": "trans"
                  },
                  {
                    "ref": {
                      "input": "vrange"
                    },
                    "value": [
                      -1.0,
                      1.0
                    ]
                  },
                  {
                    "ref": {
                      "input": "n_bins"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "saddletrans"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "track_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "track.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "trans.tsv"
                    }
                  }
                ]
              },
              {
                "key": "saddle-trans-quantiles",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded saddle trans quantiles run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "contact_type"
                    },
                    "value": "trans"
                  },
                  {
                    "ref": {
                      "input": "qrange"
                    },
                    "value": [
                      0.1,
                      0.9
                    ]
                  },
                  {
                    "ref": {
                      "input": "n_bins"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "trans-quantiles"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "track_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "track.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "trans.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-trans",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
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
                            "input": "track_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "track_selector"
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
                            "input": "expected_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "expected_selector"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_prefix"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "contact_type"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "contact_type"
                          },
                          "value": "trans"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/saddle-trans",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/modes-01/saddle-trans-quantiles",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read saddledata and saddlecounts in prefix.saddledump.npz; binedges, digitized.tsv and optional saddle_strength identify the grouping. Two additional rows/columns represent outliers. A cell with no valid pairs may be NaN. Figures use prefix.<format>.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "Read saddledata and saddlecounts in prefix.saddledump.npz; binedges, digitized.tsv and optional saddle_strength identify the grouping. Two additional rows/columns represent outliers. A cell with no valid pairs may be NaN. Figures use prefix.<format>.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "Six ordered --fig slots cover every distinct format. Further repetitions of the same format need a manual invocation and write the same filename."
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
      "id": "#virtual4c",
      "class": "CommandLineTool",
      "label": "virtual4c: Extract the profile of a viewpoint",
      "doc": "Specify a UCSC-style region and output prefix. Read prefix.tsv for one row per bin. The viewpoint's own fully covered bins and bins without observed contacts can be NaN. The example reads the stored weight.",
      "baseCommand": [
        "taf-cooltools",
        "cooltools",
        "virtual4c"
      ],
      "inputs": [
        {
          "id": "cool_path",
          "label": "Input contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the stored bins and upper-triangular pixel counts for this calculation.\nValue: A staged root Cooler HDF5 File.\nIf omitted: Provide the alternate representation of this input for data processing. Native help needs no data.\nConditions: Use the alternate literal URI for a named group. The input must have the grid and weights required by the chosen calculation.\nExample: map.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix path or collection URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an existing matrix by its path inside the execution environment.\nValue: One literal path or file.mcool::/resolutions/<bin-width>.\nIf omitted: Supply the alternative file field when required; no second positional or option is added.\nConditions: The caller must make that path visible to the backend. For coverage --store give a writable working copy.\nExample: /fixtures/collection.mcool::/resolutions/10000"
        },
        {
          "id": "viewpoint",
          "label": "Virtual viewpoint",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Extract contacts between this interval and the genomic bins.\nValue: A UCSC-style sequence:start-end location present in the selected map.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Fully inside viewpoint bins are masked in the output. Unobserved bins may be NaN.\nExample: chr1:100000-110000"
        },
        {
          "id": "clr_weight_name",
          "label": "Balancing column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -480,
            "prefix": "--clr-weight-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the per-bin balancing multipliers used for this calculation.\nValue: A case-sensitive name in the input HDF5 bins table.\nIf omitted: The installed native parser uses weight.\nConditions: Pass a zero-length string as the option's value to request raw counts; omitting the option selects weight. On an unbalanced input for insulation also give --ignore-diags.\nExample: weight",
          "taffish:cli": {
            "origin": "local",
            "long": "--clr-weight-name"
          }
        },
        {
          "id": "out_prefix",
          "label": "Result filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -470,
            "prefix": "--out-prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the base of the companion output filenames.\nValue: One writable path prefix without a required extension.\nIf omitted: Required to run this operation. A help-only query takes no data.\nConditions: Writes prefix.tsv and optional prefix.bw. This release adds no .v4C component. Accepted spellings: -o, --out-prefix.\nExample: result",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-prefix",
            "short": "-o"
          }
        },
        {
          "id": "bigwig",
          "label": "Additional bigWig track",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -460,
            "prefix": "--bigwig"
          },
          "doc": "Purpose: Request binary signal-track export after the main results have been calculated.\nValue: A no-value switch.\nIf omitted: Leave this switch off.\nConditions: The fixed image lacks bedGraphToBigWig. The request can leave the completed main table alongside a nonzero exit. See the output description for this operation.\nExample: Enable --bigwig with a named output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bigwig"
          }
        },
        {
          "id": "nproc",
          "label": "Worker processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -450,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Split supported parts of this calculation across worker processes.\nValue: Integer worker count. A value of 1 uses serial processing.\nIf omitted: The installed native parser uses 1.\nConditions: Choose a count supported by the runtime. Exact random sampling loads the whole pixel table irrespective of chunk settings. Accepted spellings: -p, --nproc.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "help",
          "label": "Command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -440,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this release's option spellings and positional order, then exit.\nValue: A no-value switch.\nIf omitted: Parse and run the chosen native operation.\nConditions: No analysis inputs are read in this mode. Accepted spellings: --help, -h.\nExample: Enable --help.",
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read prefix.tsv, including the raw count or balanced column, and inspect the input viewpoint. This release does not insert .v4C into the filename. The optional prefix.bw conversion requires an unavailable executable.",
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
          "label": "Job output files",
          "doc": "Read prefix.tsv, including the raw count or balanced column, and inspect the input viewpoint. This release does not insert .v4C into the filename. The optional prefix.bw conversion requires an unavailable executable.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.bw"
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
          "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read prefix.tsv, including the raw count or balanced column, and inspect the input viewpoint. This release does not insert .v4C into the filename. The optional prefix.bw conversion requires an unavailable executable."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The listed suffixes in the job root are collected where present. Retrieve other names, nested paths and writable input side effects at the location given to the command. Stderr remains in the runner log."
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
          "evidence": "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md"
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "viewpoint"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "nproc"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_path"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "matrix_location"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one representation of this native input.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_location"
                  }
                }
              ]
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-viewpoint",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "viewpoint"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "key": "need-out-prefix",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out_prefix"
              }
            },
            "doc": "Supply this input to perform the data operation.",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
            "doc": "Print native help on stdout without opening analysis inputs.",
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
                "input": "cool_path"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "viewpoint"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "nproc"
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
                "doc": "Print native help on stdout without opening analysis inputs.",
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/help-virtual4c-help",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "balanced",
            "label": "Extract the profile of a viewpoint",
            "doc": "Specify a UCSC-style region and output prefix. Read prefix.tsv for one row per bin. The viewpoint's own fully covered bins and bins without observed contacts can be NaN. The example reads the stored weight.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "viewpoint"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "nproc"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "viewpoint"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Specify a UCSC-style region and output prefix. Read prefix.tsv for one row per bin. The viewpoint's own fully covered bins and bins without observed contacts can be NaN. The example reads the stored weight.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "virtual"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "viewpoint"
                    },
                    "value": "chr1:100000-110000"
                  }
                ]
              },
              {
                "key": "v4c-weights",
                "doc": "A checked alternative for this task. Inspect the selected inputs, flags and outputs in the recorded v4c weights run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": "alternate"
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "alt-v4c"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "viewpoint"
                    },
                    "value": "chr1:100000-120000"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-balanced",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "viewpoint"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_prefix"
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                              "input": "clr_weight_name"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "clr_weight_name"
                            },
                            "value": ""
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/virtual4c",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/native-extra-01/v4c-weights",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "raw",
            "label": "Extract an unbalanced viewpoint profile",
            "doc": "Pass an empty weight name. Inspect the count column in prefix.tsv. For the first bin of the small matrix the raw profile reports 2 at the adjacent bin, 1 at the first chr2 bin and missing at the viewpoint.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "clr_weight_name"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "viewpoint"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "bigwig"
              },
              {
                "input": "nproc"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "clr_weight_name"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "viewpoint"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass an empty weight name. Inspect the count column in prefix.tsv. For the first bin of the small matrix the raw profile reports 2 at the adjacent bin, 1 at the first chr2 bin and missing at the viewpoint.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clr_weight_name"
                    },
                    "value": ""
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "tiny4c"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "viewpoint"
                    },
                    "value": "chr1:0-1000"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-raw",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "viewpoint"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_prefix"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "clr_weight_name"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "clr_weight_name"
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
                              "input": "bigwig"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "bigwig"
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
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/probe-01/virtual-raw",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "bigwig",
            "label": "Request a binary viewpoint track",
            "doc": "The tabular profile is saved before bigWig conversion. The converter is missing in this release. The actual paths use prefix.tsv and prefix.bw; the executable does not insert .v4C into either filename.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bigwig"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "viewpoint"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "clr_weight_name"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bigwig"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "viewpoint"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The tabular profile is saved before bigWig conversion. The converter is missing in this release. The actual paths use prefix.tsv and prefix.bw; the executable does not insert .v4C into either filename.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bigwig"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "big-v4c"
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "viewpoint"
                    },
                    "value": "chr1:100000-110000"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bigwig",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "matrix_location"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "viewpoint"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_prefix"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bigwig"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "bigwig"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
                  "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/native-extra-01/v4c-bigwig",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect capture.stdout for table or query output when the chosen operation writes there. Read prefix.tsv, including the raw count or balanced column, and inspect the input viewpoint. This release does not insert .v4C into the filename. The optional prefix.bw conversion requires an unavailable executable.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for progress, missing dependencies, incompatible inputs and exceptions. A nonzero exit can follow a partially written file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Read the operation results",
            "doc": "Read prefix.tsv, including the raw count or balanced column, and inspect the input viewpoint. This release does not insert .v4C into the filename. The optional prefix.bw conversion requires an unavailable executable.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/image-01/commands.json",
              "logs/bio/tools/cooltools/0.7.1-r2/rev-1/source-01/result.json"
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
