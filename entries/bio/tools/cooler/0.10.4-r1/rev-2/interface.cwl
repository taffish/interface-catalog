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
  "taffish:entryBasis": "The release tag supplies taf-cooler and its help. The installed Cooler 0.10.4 console script, verified against the exact wheel and source, has 23 public Click nodes including root and cload. Host queries and the native version query are listed separately. Packaged dependencies do not define Cooler processes.",
  "taffish:app": {
    "repository": "https://github.com/taffish/cooler",
    "name": "cooler",
    "version": "0.10.4-r1",
    "command": "taf-cooler"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a package task",
      "doc": "Print the tagged TAFFISH manual. -h and --help are host help; -v and --version identify the packaging release. For a native subcommand use taf-cooler cooler followed by the subcommand. A bare non-option name instead selects a separate executable in command mode.",
      "baseCommand": [
        "taf-cooler",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the tagged TAFFISH manual. -h and --help are host help; -v and --version identify the packaging release. For a native subcommand use taf-cooler cooler followed by the subcommand. A bare non-option name instead selects a separate executable in command mode.",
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
          "doc": "Print the tagged TAFFISH manual. -h and --help are host help; -v and --version identify the packaging release. For a native subcommand use taf-cooler cooler followed by the subcommand. A bare non-option name instead selects a separate executable in command mode."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for launcher or native argument errors."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#cooler",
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
            "doc": "Print the tagged TAFFISH manual. -h and --help are host help; -v and --version identify the packaging release. For a native subcommand use taf-cooler cooler followed by the subcommand. A bare non-option name instead selects a separate executable in command mode.",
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
                "doc": "Print the tagged TAFFISH manual. -h and --help are host help; -v and --version identify the packaging release. For a native subcommand use taf-cooler cooler followed by the subcommand. A bare non-option name instead selects a separate executable in command mode.",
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
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/host-01/help",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the tagged TAFFISH manual. -h and --help are host help; -v and --version identify the packaging release. For a native subcommand use taf-cooler cooler followed by the subcommand. A bare non-option name instead selects a separate executable in command mode.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for launcher or native argument errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "doc": "Print the host release 0.10.4-r1, repository and launcher identity on stdout. The short host switch is -v.",
      "baseCommand": [
        "taf-cooler",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the host release 0.10.4-r1, repository and launcher identity on stdout. The short host switch is -v.",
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
          "doc": "Print the host release 0.10.4-r1, repository and launcher identity on stdout. The short host switch is -v."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for launcher or native argument errors."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
            "doc": "Print the host release 0.10.4-r1, repository and launcher identity on stdout. The short host switch is -v.",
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
                "doc": "Print the host release 0.10.4-r1, repository and launcher identity on stdout. The short host switch is -v.",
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
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/host-01/version",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the host release 0.10.4-r1, repository and launcher identity on stdout. The short host switch is -v.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for launcher or native argument errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "label": "Preview the default invocation",
      "doc": "Print the generated shell for the default Cooler invocation on stdout. The image supports amd64 and arm64. To inspect a particular command manually, pass its arguments after --compile.",
      "baseCommand": [
        "taf-cooler",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the generated shell for the default Cooler invocation on stdout. The image supports amd64 and arm64. To inspect a particular command manually, pass its arguments after --compile.",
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
          "doc": "Print the generated shell for the default Cooler invocation on stdout. The image supports amd64 and arm64. To inspect a particular command manually, pass its arguments after --compile."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for launcher or native argument errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Optional command and argument tails after --compile are documented for manual use."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
            "label": "Preview the default invocation",
            "doc": "Print the generated shell for the default Cooler invocation on stdout. The image supports amd64 and arm64. To inspect a particular command manually, pass its arguments after --compile.",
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
                "doc": "Print the generated shell for the default Cooler invocation on stdout. The image supports amd64 and arm64. To inspect a particular command manually, pass its arguments after --compile.",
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
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/host-01/compile",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the generated shell for the default Cooler invocation on stdout. The image supports amd64 and arm64. To inspect a particular command manually, pass its arguments after --compile.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for launcher or native argument errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The fixed invocation and documented host or native query are bound. Optional command and argument tails after --compile are documented for manual use."
        }
      }
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Read the Cooler version",
      "doc": "Print cooler, version 0.10.4. The equivalent native option is -V. The wrapper's -- --version selects the default executable.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print cooler, version 0.10.4. The equivalent native option is -V. The wrapper's -- --version selects the default executable.",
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
          "doc": "Print cooler, version 0.10.4. The equivalent native option is -V. The wrapper's -- --version selects the default executable."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for launcher or native argument errors."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the Cooler version",
            "doc": "Print cooler, version 0.10.4. The equivalent native option is -V. The wrapper's -- --version selects the default executable.",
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
                "doc": "Print cooler, version 0.10.4. The equivalent native option is -V. The wrapper's -- --version selects the default executable.",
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
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/version.stdout",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print cooler, version 0.10.4. The equivalent native option is -V. The wrapper's -- --version selects the default executable.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for launcher or native argument errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#cooler",
      "class": "CommandLineTool",
      "label": "Choose a Cooler operation",
      "doc": "Read the native root menu and select a listed operation. The native --verbose/-v raises verbosity before a subcommand; two or more occurrences additionally request process information at exit. --debug/-d requests a post-mortem debugger on error. With no subcommand or query the native root prints usage and exits 2. These global options precede the subcommand. The root version query uses --version/-V.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the native root menu and select a listed operation. The native --verbose/-v raises verbosity before a subcommand; two or more occurrences additionally request process information at exit. --debug/-d requests a post-mortem debugger on error. With no subcommand or query the native root prints usage and exits 2. These global options precede the subcommand. The root version query uses --version/-V.",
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
          "doc": "Read the native root menu and select a listed operation. The native --verbose/-v raises verbosity before a subcommand; two or more occurrences additionally request process information at exit. --debug/-d requests a post-mortem debugger on error. With no subcommand or query the native root prints usage and exits 2. These global options precede the subcommand. The root version query uses --version/-V."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for launcher or native argument errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Native root verbosity count and interactive --debug are manual global options before a subcommand."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#balance",
            "#cload",
            "#coarsen",
            "#csort",
            "#digest",
            "#dump",
            "#ls",
            "#cp",
            "#ln",
            "#mv",
            "#tree",
            "#attrs",
            "#info",
            "#load",
            "#makebins",
            "#merge",
            "#show",
            "#zoomify",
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
            "label": "Choose a Cooler operation",
            "doc": "Read the native root menu and select a listed operation. The native --verbose/-v raises verbosity before a subcommand; two or more occurrences additionally request process information at exit. --debug/-d requests a post-mortem debugger on error. With no subcommand or query the native root prints usage and exits 2. These global options precede the subcommand. The root version query uses --version/-V.",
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
                "doc": "Read the native root menu and select a listed operation. The native --verbose/-v raises verbosity before a subcommand; two or more occurrences additionally request process information at exit. --debug/-d requests a post-mortem debugger on error. With no subcommand or query the native root prints usage and exits 2. These global options precede the subcommand. The root version query uses --version/-V.",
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
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/root",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the native root menu and select a listed operation. The native --verbose/-v raises verbosity before a subcommand; two or more occurrences additionally request process information at exit. --debug/-d requests a post-mortem debugger on error. With no subcommand or query the native root prints usage and exits 2. These global options precede the subcommand. The root version query uses --version/-V.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for launcher or native argument errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The fixed invocation and documented host or native query are bound. Native root verbosity count and interactive --debug are manual global options before a subcommand."
        }
      }
    },
    {
      "id": "#cload",
      "class": "CommandLineTool",
      "label": "Choose a contact reader",
      "doc": "Choose pairs for generic text or stdin, tabix for a positionally indexed file, hiclib for HDF5 contacts, or pairix for a block index that needs an additional library. Calling cload without a reader or an explicit help switch prints usage and exits 2.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "cload",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Choose pairs for generic text or stdin, tabix for a positionally indexed file, hiclib for HDF5 contacts, or pairix for a block index that needs an additional library. Calling cload without a reader or an explicit help switch prints usage and exits 2.",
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
          "doc": "Choose pairs for generic text or stdin, tabix for a positionally indexed file, hiclib for HDF5 contacts, or pairix for a block index that needs an additional library. Calling cload without a reader or an explicit help switch prints usage and exits 2."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for launcher or native argument errors."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#cload-pairs",
            "#cload-tabix",
            "#cload-hiclib",
            "#cload-pairix"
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
            "label": "Choose a contact reader",
            "doc": "Choose pairs for generic text or stdin, tabix for a positionally indexed file, hiclib for HDF5 contacts, or pairix for a block index that needs an additional library. Calling cload without a reader or an explicit help switch prints usage and exits 2.",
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
                "doc": "Choose pairs for generic text or stdin, tabix for a positionally indexed file, hiclib for HDF5 contacts, or pairix for a block index that needs an additional library. Calling cload without a reader or an explicit help switch prints usage and exits 2.",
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
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/cload",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Choose pairs for generic text or stdin, tabix for a positionally indexed file, hiclib for HDF5 contacts, or pairix for a block index that needs an additional library. Calling cload without a reader or an explicit help switch prints usage and exits 2.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for launcher or native argument errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#balance",
      "class": "CommandLineTool",
      "label": "cooler balance",
      "doc": "By default, balance writes weights into the input matrix (bins/weight unless --name selects another column). Use a writable copy; --force permits replacing an existing weight column. To check without modifying the matrix, use --check: exit 0 means the column is present, 1 means it is absent; this does not test convergence. To calculate and print the weights instead of storing them, use --stdout. This version still opens the matrix for writing in --stdout mode; supply a writable copy.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "balance"
      ],
      "inputs": [
        {
          "id": "cool_uri",
          "label": "Contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the matrix supplying bins, pixels and attributes.\nValue: A staged root .cool file.\nIf omitted: Use the alternative group URI. A matrix is required except for help.\nConditions: For a group in a multiresolution file use the separate native URI field.\nExample: matrix.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix or group URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an HDF5 group using its exact backend-visible location.\nValue: One path or file::/group token. A bare file addresses its root.\nIf omitted: Use the alternate staged file where available. For balancing calculations, supply the writable URI.\nConditions: Make the file available at this location before launch. No File staging or URI construction is performed for this text.\nExample: /fixtures/multi.mcool::/resolutions/4"
        },
        {
          "id": "cis_only",
          "label": "Within-chromosome weights",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -299,
            "prefix": "--cis-only"
          },
          "doc": "Purpose: Use cis contacts to estimate balance weights.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: Select at most one of cis-only and trans-only during computation.\nExample: Enable --cis-only to use intrachromosomal contacts.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cis-only"
          }
        },
        {
          "id": "trans_only",
          "label": "Between-chromosome weights",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -298,
            "prefix": "--trans-only"
          },
          "doc": "Purpose: Use trans contacts to estimate balance weights.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: Select at most one of cis-only and trans-only during computation.\nExample: Enable --trans-only to use interchromosomal contacts.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trans-only"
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
            "position": -297,
            "prefix": "--ignore-diags"
          },
          "doc": "Purpose: Exclude the specified number of near-diagonal offsets from balancing.\nValue: Integer count of diagonals starting at the main diagonal.\nIf omitted: The installed 0.10.4 parser uses 2.\nConditions: Zero retains the main diagonal. A base-pair exclusion can enlarge the excluded span.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-diags"
          }
        },
        {
          "id": "ignore_dist",
          "label": "Excluded diagonal distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--ignore-dist"
          },
          "doc": "Purpose: Derive a minimum diagonal exclusion from a genomic distance.\nValue: Integer base pairs.\nIf omitted: Use the diagonal-count setting without an extra distance cutoff.\nConditions: Uses fixed bin size to convert distance; combines with the diagonal-count setting.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-dist"
          }
        },
        {
          "id": "mad_max",
          "label": "MAD outlier threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -295,
            "prefix": "--mad-max"
          },
          "doc": "Purpose: Filter bins with low marginal counts relative to the median absolute deviation.\nValue: Numerical threshold in median absolute deviations of log marginal sums.\nIf omitted: The installed 0.10.4 parser uses 5.\nConditions: A zero threshold disables this filter in the native routine.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--mad-max"
          }
        },
        {
          "id": "min_nnz",
          "label": "Minimum nonzero partners",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -294,
            "prefix": "--min-nnz"
          },
          "doc": "Purpose: Mask bins with too few nonzero interactions.\nValue: Integer number of nonzero contacts per bin for the filter.\nIf omitted: The installed 0.10.4 parser uses 10.\nConditions: Small matrices can lose all usable bins under default filters.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-nnz"
          }
        },
        {
          "id": "min_count",
          "label": "Minimum marginal count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -293,
            "prefix": "--min-count"
          },
          "doc": "Purpose: Exclude bins whose marginal count is too small.\nValue: Integer count in the chosen balancing data.\nIf omitted: The installed 0.10.4 parser uses 0.\nConditions: Check the resulting weight vector for masked bins.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-count"
          }
        },
        {
          "id": "blacklist",
          "label": "Bins to mask",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -292,
            "prefix": "--blacklist",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Exclude bins overlapping supplied intervals from balancing.\nValue: A staged tab-separated BED-like file of chromosome, start and end.\nIf omitted: No external regions are masked.\nConditions: Chromosome names must occur in the matrix.\nExample: bins.bed",
          "taffish:cli": {
            "origin": "local",
            "long": "--blacklist"
          }
        },
        {
          "id": "nproc",
          "label": "Worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -291,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Choose the number of parallel workers requested for this operation.\nValue: Integer number of processes or sort workers. Accepted spellings: --nproc, -p.\nIf omitted: The installed 0.10.4 parser uses 8.\nConditions: One is appropriate for the small fixture. Balancing inside zoomify has a separate worker setting.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "chunksize",
          "label": "Chunk size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -290,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Control how many records are processed together.\nValue: Integer count of rows, pixels or contacts for this command; not a size in bytes. Accepted spellings: --chunksize, -c.\nIf omitted: The installed 0.10.4 parser uses 10000000.\nConditions: Large chunks increase memory demand. Use a positive count for data processing.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize",
            "short": "-c"
          }
        },
        {
          "id": "tol",
          "label": "Convergence tolerance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -289,
            "prefix": "--tol"
          },
          "doc": "Purpose: Stop when the variance criterion reaches the supplied tolerance.\nValue: Floating-point variance threshold.\nIf omitted: The installed 0.10.4 parser uses 1e-05.\nConditions: Inspect the stored converged attribute or stderr, especially at the iteration cap.\nExample: 0.001",
          "taffish:cli": {
            "origin": "local",
            "long": "--tol"
          }
        },
        {
          "id": "max_iters",
          "label": "Iteration cap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -288,
            "prefix": "--max-iters"
          },
          "doc": "Purpose: Limit balancing iterations.\nValue: Integer number of iterations.\nIf omitted: The installed 0.10.4 parser uses 200.\nConditions: At the limit the selected convergence policy controls the result.\nExample: 12",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-iters"
          }
        },
        {
          "id": "name",
          "label": "Weight column name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -287,
            "prefix": "--name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the name to check or store in the bins group.\nValue: A dataset name, such as weight.\nIf omitted: The installed 0.10.4 parser uses 'weight'.\nConditions: dump --balanced reads weight. Custom names must be inspected in the bins table.\nExample: weight",
          "taffish:cli": {
            "origin": "local",
            "long": "--name"
          }
        },
        {
          "id": "force",
          "label": "Replace existing weights",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -286,
            "prefix": "--force"
          },
          "doc": "Purpose: Allow an existing weight column of the selected name to be replaced.\nValue: A switch with no value. Accepted spellings: --force, -f.\nIf omitted: Leave this switch off.\nConditions: The old column can be removed before the new computation completes.\nExample: Enable --force only on a working copy whose weights may be replaced.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          }
        },
        {
          "id": "check",
          "label": "Check weight presence",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -285,
            "prefix": "--check"
          },
          "doc": "Purpose: Check whether a bins dataset with the chosen name exists.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: Exits 0 when present and 1 when absent. It does not test numerical quality or convergence.\nExample: Enable --check before reading an existing weight vector.",
          "taffish:cli": {
            "origin": "local",
            "long": "--check"
          }
        },
        {
          "id": "stdout",
          "label": "Print weight values",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -284,
            "prefix": "--stdout"
          },
          "doc": "Purpose: Print the calculated weight vector instead of storing it.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: This version still opens the matrix with r+ before computing. Provide a writable private copy.\nExample: Enable --stdout to inspect the vector.",
          "taffish:cli": {
            "origin": "local",
            "long": "--stdout"
          }
        },
        {
          "id": "convergence_policy",
          "label": "Action at iteration limit",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "store_final",
                "store_nan",
                "discard",
                "error"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -283,
            "prefix": "--convergence-policy"
          },
          "doc": "Purpose: Control what happens if the variance target is not reached.\nValue: store_final keeps the last iterate; store_nan uses NaNs; discard exits zero without a result; error exits nonzero.\nIf omitted: The installed 0.10.4 parser uses 'store_final'.\nConditions: A successful exit under discard can leave no column. Check the named dataset and diagnostics.\nExample: discard",
          "taffish:cli": {
            "origin": "local",
            "long": "--convergence-policy"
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
            "position": -282,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "cool_uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "cis_only"
              },
              {
                "input": "trans_only"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "ignore_dist"
              },
              {
                "input": "mad_max"
              },
              {
                "input": "min_nnz"
              },
              {
                "input": "min_count"
              },
              {
                "input": "blacklist"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "tol"
              },
              {
                "input": "max_iters"
              },
              {
                "input": "name"
              },
              {
                "input": "force"
              },
              {
                "input": "check"
              },
              {
                "input": "stdout"
              },
              {
                "input": "convergence_policy"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-uri",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_uri"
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
            "doc": "Choose one representation for the native cool_uri argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-cool-uri",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_uri"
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
            "doc": "Provide the required native cool_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "balance-mode",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "cis_only"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "cis_only"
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
                          "input": "trans_only"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "trans_only"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Choose at most one contact subset for computation.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "check"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "check"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "writable-computation",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "matrix_location"
              }
            },
            "doc": "Supply the backend-visible writable working copy for computation, including stdout mode. The staged File is for read-only checks.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "check"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "check"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "cool_uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "cis_only"
              },
              {
                "input": "trans_only"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "ignore_dist"
              },
              {
                "input": "mad_max"
              },
              {
                "input": "min_nnz"
              },
              {
                "input": "min_count"
              },
              {
                "input": "blacklist"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "tol"
              },
              {
                "input": "max_iters"
              },
              {
                "input": "name"
              },
              {
                "input": "force"
              },
              {
                "input": "check"
              },
              {
                "input": "stdout"
              },
              {
                "input": "convergence_policy"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/balance",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "check",
            "label": "Check for weights",
            "doc": "Read a Cooler root and check bins/weight. A present column gives exit 0 and an absent one gives exit 1. This does not test convergence.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "check"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "cis_only"
              },
              {
                "input": "trans_only"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "ignore_dist"
              },
              {
                "input": "mad_max"
              },
              {
                "input": "min_nnz"
              },
              {
                "input": "min_count"
              },
              {
                "input": "blacklist"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "tol"
              },
              {
                "input": "max_iters"
              },
              {
                "input": "name"
              },
              {
                "input": "force"
              },
              {
                "input": "stdout"
              },
              {
                "input": "convergence_policy"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "check"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a Cooler root and check bins/weight. A present column gives exit 0 and an absent one gives exit 1. This does not test convergence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "weights.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "check"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-check",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_uri"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "check"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "check"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/weight-present",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "store",
            "label": "Calculate and store weights",
            "doc": "Use an expendable, writable matrix at the backend-visible location. Inspect bins/weight, its converged attribute and the iteration log.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "min_nnz"
              },
              {
                "input": "mad_max"
              },
              {
                "input": "tol"
              },
              {
                "input": "max_iters"
              },
              {
                "input": "cool_uri"
              },
              {
                "input": "cis_only"
              },
              {
                "input": "trans_only"
              },
              {
                "input": "ignore_dist"
              },
              {
                "input": "min_count"
              },
              {
                "input": "blacklist"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "name"
              },
              {
                "input": "force"
              },
              {
                "input": "check"
              },
              {
                "input": "stdout"
              },
              {
                "input": "convergence_policy"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "matrix_location"
              },
              {
                "input": "nproc"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "min_nnz"
              },
              {
                "input": "mad_max"
              },
              {
                "input": "tol"
              },
              {
                "input": "max_iters"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an expendable, writable matrix at the backend-visible location. Inspect bins/weight, its converged attribute and the iteration log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix_location"
                    },
                    "value": "/work-copy/weights.cool"
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "min_nnz"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "mad_max"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "tol"
                    },
                    "value": 0.001
                  },
                  {
                    "ref": {
                      "input": "max_iters"
                    },
                    "value": 12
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
                      "op": "defined",
                      "ref": {
                        "input": "matrix_location"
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
                              "input": "check"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "check"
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
                              "input": "stdout"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "stdout"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/balance-store",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "print",
            "label": "Print weights",
            "doc": "Supply a writable private matrix even with --stdout. Read the calculated vector on stdout and convergence diagnostics on stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix_location"
              },
              {
                "input": "stdout"
              },
              {
                "input": "nproc"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "min_nnz"
              },
              {
                "input": "mad_max"
              },
              {
                "input": "tol"
              },
              {
                "input": "max_iters"
              },
              {
                "input": "cool_uri"
              },
              {
                "input": "cis_only"
              },
              {
                "input": "trans_only"
              },
              {
                "input": "ignore_dist"
              },
              {
                "input": "min_count"
              },
              {
                "input": "blacklist"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "name"
              },
              {
                "input": "force"
              },
              {
                "input": "check"
              },
              {
                "input": "convergence_policy"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "matrix_location"
              },
              {
                "input": "stdout"
              },
              {
                "input": "nproc"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "min_nnz"
              },
              {
                "input": "mad_max"
              },
              {
                "input": "tol"
              },
              {
                "input": "max_iters"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a writable private matrix even with --stdout. Read the calculated vector on stdout and convergence diagnostics on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix_location"
                    },
                    "value": "/work-copy/weights.cool"
                  },
                  {
                    "ref": {
                      "input": "stdout"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "min_nnz"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "mad_max"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "tol"
                    },
                    "value": 0.001
                  },
                  {
                    "ref": {
                      "input": "max_iters"
                    },
                    "value": 12
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-print",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix_location"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdout"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdout"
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
                              "input": "check"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "check"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/balance-stdout",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "discard",
            "label": "Discard an unconverged vector",
            "doc": "Select another weight name on a writable copy. In the example a one-iteration cap returns exit 0 with no bins/discarded dataset.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix_location"
              },
              {
                "input": "name"
              },
              {
                "input": "convergence_policy"
              },
              {
                "input": "max_iters"
              },
              {
                "input": "nproc"
              },
              {
                "input": "min_nnz"
              },
              {
                "input": "mad_max"
              },
              {
                "input": "ignore_diags"
              },
              {
                "input": "cool_uri"
              },
              {
                "input": "cis_only"
              },
              {
                "input": "trans_only"
              },
              {
                "input": "ignore_dist"
              },
              {
                "input": "min_count"
              },
              {
                "input": "blacklist"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "tol"
              },
              {
                "input": "force"
              },
              {
                "input": "check"
              },
              {
                "input": "stdout"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "matrix_location"
              },
              {
                "input": "name"
              },
              {
                "input": "convergence_policy"
              },
              {
                "input": "max_iters"
              },
              {
                "input": "nproc"
              },
              {
                "input": "min_nnz"
              },
              {
                "input": "mad_max"
              },
              {
                "input": "ignore_diags"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select another weight name on a writable copy. In the example a one-iteration cap returns exit 0 with no bins/discarded dataset.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix_location"
                    },
                    "value": "/work-copy/weights.cool"
                  },
                  {
                    "ref": {
                      "input": "name"
                    },
                    "value": "discarded"
                  },
                  {
                    "ref": {
                      "input": "convergence_policy"
                    },
                    "value": "discard"
                  },
                  {
                    "ref": {
                      "input": "max_iters"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_nnz"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "mad_max"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "ignore_diags"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-discard",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix_location"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "convergence_policy"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "convergence_policy"
                          },
                          "value": "discard"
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
                              "input": "check"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "check"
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
                              "input": "stdout"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "stdout"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/balance-discard",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Check stdout for presence and printed weights. A storing run changes bins/<name> in the writable input. Inspect its converged attribute and stderr; discard can exit 0 without creating a column.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#cload-hiclib",
      "class": "CommandLineTool",
      "label": "cooler cload hiclib",
      "doc": "Supply sorted HDF5 arrays chrms1, cuts1, chrms2 and cuts2 with matching chromosome order. Compare the five stored pixels in hiclib.cool.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "cload",
        "hiclib"
      ],
      "inputs": [
        {
          "id": "bins",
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
          "doc": "Purpose: Define how genomic positions map to matrix rows and columns.\nValue: A staged BED-like table with chromosome, zero-based start and exclusive end in genome order.\nIf omitted: Supply the alternative backend-visible sizes path with a bin width.\nConditions: For fixed bins from chromosome lengths select the alternate chromsizes:width argument.\nExample: bins.bed"
        },
        {
          "id": "bins_spec",
          "label": "Chromosome sizes and width",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Generate equal-width bins while reading contacts or pixels.\nValue: One backend-visible two-column chromosome-sizes path, a colon and a positive width in base pairs.\nIf omitted: Supply the alternative staged BED bin table.\nConditions: The sizes file must be accessible at the literal path. The final bin may be shorter.\nExample: /fixtures/chrom.sizes:2"
        },
        {
          "id": "pairs_path",
          "label": "Contact records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read pairs whose ends will be assigned to bins or sorted.\nValue: A staged hiclib-style HDF5 contact list.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Sorted first-axis chrms1/cuts1 and matching chrms2/cuts2 datasets in upper order.\nExample: contacts.h5"
        },
        {
          "id": "cool_path",
          "label": "Output matrix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the new Cooler collection to this location.\nValue: One writable .cool path or path::/group, relative to the working directory or visible on the backend.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Default creation can truncate an existing file. Use a fresh destination unless you intend replacement.\nExample: result.cool"
        },
        {
          "id": "metadata",
          "label": "User metadata",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -297,
            "prefix": "--metadata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Embed the contents of a JSON file as the collection's user metadata.\nValue: A staged JSON document readable in the execution environment.\nIf omitted: No user metadata file is supplied.\nConditions: Use info --metadata to read this object later.\nExample: metadata.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--metadata"
          }
        },
        {
          "id": "assembly",
          "label": "Assembly label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--assembly",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Store the assembly identifier with the matrix.\nValue: An identifying text label; it does not load a reference.\nIf omitted: No explicit assembly name is supplied.\nConditions: Use a label consistent with the chromosome coordinates supplied.\nExample: example",
          "taffish:cli": {
            "origin": "local",
            "long": "--assembly"
          }
        },
        {
          "id": "chunksize",
          "label": "Chunk size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -295,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Control how many records are processed together.\nValue: Integer count of rows, pixels or contacts for this command; not a size in bytes. Accepted spellings: --chunksize, -c.\nIf omitted: The installed 0.10.4 parser uses 100000000.\nConditions: Large chunks increase memory demand. Use a positive count for data processing.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize",
            "short": "-c"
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
            "position": -294,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Inspect the output collection's pixels and bins against the sorted contact list.",
          "outputBinding": {
            "glob": [
              "*.cool"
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "bins"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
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
            "key": "one-bins",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "bins"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "bins_spec"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation for the native bins argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-bins",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "bins"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bins_spec"
                  }
                }
              ]
            },
            "doc": "Provide the required native bins argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-pairs-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "pairs_path"
              }
            },
            "doc": "Provide the required native pairs_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "cool_path"
              }
            },
            "doc": "Provide the required native cool_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "bins"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/cload-hiclib",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "hdf5",
            "label": "Bin a hiclib contact list",
            "doc": "Supply sorted HDF5 arrays chrms1, cuts1, chrms2 and cuts2 with matching chromosome order. Compare the five stored pixels in hiclib.cool.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bins"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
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
                "input": "bins"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply sorted HDF5 arrays chrms1, cuts1, chrms2 and cuts2 with matching chromosome order. Compare the five stored pixels in hiclib.cool.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins"
                    },
                    "value": {
                      "class": "File",
                      "location": "bins.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "pairs_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.h5"
                    }
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": "hiclib.cool"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hdf5",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins_spec"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pairs_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/cload-hiclib",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Inspect the output collection's pixels and bins against the sorted contact list.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#cload-pairix",
      "class": "CommandLineTool",
      "label": "cooler cload pairix",
      "doc": "Requires block-sorted BGZF contacts, an adjacent .px2, a matching bin grid and pypairix. The released image lacks the module; its diagnostic precedes creation of a usable matrix.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "cload",
        "pairix"
      ],
      "inputs": [
        {
          "id": "bins",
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
          "doc": "Purpose: Define how genomic positions map to matrix rows and columns.\nValue: A staged BED-like table with chromosome, zero-based start and exclusive end in genome order.\nIf omitted: Supply the alternative backend-visible sizes path with a bin width.\nConditions: For fixed bins from chromosome lengths select the alternate chromsizes:width argument.\nExample: bins.bed"
        },
        {
          "id": "bins_spec",
          "label": "Chromosome sizes and width",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Generate equal-width bins while reading contacts or pixels.\nValue: One backend-visible two-column chromosome-sizes path, a colon and a positive width in base pairs.\nIf omitted: Supply the alternative staged BED bin table.\nConditions: The sizes file must be accessible at the literal path. The final bin may be shorter.\nExample: /fixtures/chrom.sizes:2"
        },
        {
          "id": "pairs_path",
          "label": "Contact records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read pairs whose ends will be assigned to bins or sorted.\nValue: A block-sorted BGZF contact list with its .px2 index.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Both pypairix and a matching index are required; the fixed image lacks pypairix.\nExample: contacts.blksrt.pairs.gz",
          "secondaryFiles": [
            {
              "pattern": ".px2",
              "required": true
            }
          ]
        },
        {
          "id": "cool_path",
          "label": "Output matrix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the new Cooler collection to this location.\nValue: One writable .cool path or path::/group, relative to the working directory or visible on the backend.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Default creation can truncate an existing file. Use a fresh destination unless you intend replacement.\nExample: result.cool"
        },
        {
          "id": "metadata",
          "label": "User metadata",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -297,
            "prefix": "--metadata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Embed the contents of a JSON file as the collection's user metadata.\nValue: A staged JSON document readable in the execution environment.\nIf omitted: No user metadata file is supplied.\nConditions: Use info --metadata to read this object later.\nExample: metadata.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--metadata"
          }
        },
        {
          "id": "assembly",
          "label": "Assembly label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--assembly",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Store the assembly identifier with the matrix.\nValue: An identifying text label; it does not load a reference.\nIf omitted: No explicit assembly name is supplied.\nConditions: Use a label consistent with the chromosome coordinates supplied.\nExample: example",
          "taffish:cli": {
            "origin": "local",
            "long": "--assembly"
          }
        },
        {
          "id": "nproc",
          "label": "Worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -295,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Choose the number of parallel workers requested for this operation.\nValue: Integer number of processes or sort workers. Accepted spellings: --nproc, -p.\nIf omitted: The installed 0.10.4 parser uses 8.\nConditions: One is appropriate for the small fixture. Balancing inside zoomify has a separate worker setting.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "zero_based",
          "label": "Zero-based positions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -294,
            "prefix": "--zero-based"
          },
          "doc": "Purpose: Interpret contact positions using a zero origin.\nValue: A switch with no value. Accepted spellings: --zero-based, -0.\nIf omitted: Leave this switch off.\nConditions: Set only when the coordinate values start at zero, independently of the field numbers.\nExample: Enable --zero-based for zero-origin position values.",
          "taffish:cli": {
            "origin": "local",
            "long": "--zero-based",
            "short": "-0"
          }
        },
        {
          "id": "max_split",
          "label": "Chromosome partitions",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -293,
            "prefix": "--max-split"
          },
          "doc": "Purpose: Bound the number of pieces assigned from each chromosome.\nValue: Integer maximum number of splits per chromosome. Accepted spellings: --max-split, -s.\nIf omitted: The installed 0.10.4 parser uses 2.\nConditions: Applies to indexed contact-list input.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-split",
            "short": "-s"
          }
        },
        {
          "id": "block_char",
          "label": "Pairix block separator",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -292,
            "prefix": "--block-char",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the delimiter used in the pairix composite chromosome keys.\nValue: One delimiter used when the .px2 index was created.\nIf omitted: The installed 0.10.4 parser uses '|'.\nConditions: The release image lacks pypairix. The native default vertical bar also cannot be supplied explicitly through the fixed word encoder.\nExample: _",
          "taffish:cli": {
            "origin": "local",
            "long": "--block-char"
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
            "position": -291,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "A completed run would write a Cooler. This exact release lacks pypairix and the intended computation fails.",
          "outputBinding": {
            "glob": [
              "*.cool"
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The native reader is documented. Its pypairix dependency is unavailable in the fixed image."
        ],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "bins"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "nproc"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "max_split"
              },
              {
                "input": "block_char"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-bins",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "bins"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "bins_spec"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation for the native bins argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-bins",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "bins"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bins_spec"
                  }
                }
              ]
            },
            "doc": "Provide the required native bins argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-pairs-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "pairs_path"
              }
            },
            "doc": "Provide the required native pairs_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "cool_path"
              }
            },
            "doc": "Provide the required native cool_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "bins"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "nproc"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "max_split"
              },
              {
                "input": "block_char"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/cload-pairix",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "indexed",
            "label": "Read Pairix-indexed contacts",
            "doc": "Requires block-sorted BGZF contacts, an adjacent .px2, a matching bin grid and pypairix. The released image lacks the module; its diagnostic precedes creation of a usable matrix.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bins"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "nproc"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "max_split"
              },
              {
                "input": "block_char"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "nproc"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Requires block-sorted BGZF contacts, an adjacent .px2, a matching bin grid and pypairix. The released image lacks the module; its diagnostic precedes creation of a usable matrix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins"
                    },
                    "value": {
                      "class": "File",
                      "location": "hg19.bins.2000kb.bed.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "pairs_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.blksrt.pairs.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": "pairix.cool"
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-indexed",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins_spec"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pairs_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/cload-pairix",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "A completed run would write a Cooler. This exact release lacks pypairix and the intended computation fails.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#cload-pairs",
      "class": "CommandLineTool",
      "label": "cooler cload pairs",
      "doc": "Choose the four one-based column numbers following the read ID. Twenty-eight unsorted records can be binned into five stored pixels in pairs.cool.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "cload",
        "pairs"
      ],
      "inputs": [
        {
          "id": "bins",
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
          "doc": "Purpose: Define how genomic positions map to matrix rows and columns.\nValue: A staged BED-like table with chromosome, zero-based start and exclusive end in genome order.\nIf omitted: Supply the alternative backend-visible sizes path with a bin width.\nConditions: For fixed bins from chromosome lengths select the alternate chromsizes:width argument.\nExample: bins.bed"
        },
        {
          "id": "bins_spec",
          "label": "Chromosome sizes and width",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Generate equal-width bins while reading contacts or pixels.\nValue: One backend-visible two-column chromosome-sizes path, a colon and a positive width in base pairs.\nIf omitted: Supply the alternative staged BED bin table.\nConditions: The sizes file must be accessible at the literal path. The final bin may be shorter.\nExample: /fixtures/chrom.sizes:2"
        },
        {
          "id": "pairs_path",
          "label": "Contact records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read pairs whose ends will be assigned to bins or sorted.\nValue: A staged pairs file in the format required by the selected reader.\nIf omitted: Select the dash for a finite stdin stream instead, or provide this file.\nConditions: Chromosome names and ordering must agree with the bin definition or sorting list.\nExample: contacts.pairs"
        },
        {
          "id": "stream",
          "label": "Read records from stdin",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-"
          },
          "doc": "Purpose: Pass a literal dash in the data-file position.\nValue: A switch emitting the positional token -.\nIf omitted: Supply a named data file; omission does not connect stdin.\nConditions: Provide a finite stream in the format required by the selected command. The form does not open a pipe.\nExample: Enable the dash and provide the rows from contacts.pairs."
        },
        {
          "id": "cool_path",
          "label": "Output matrix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the new Cooler collection to this location.\nValue: One writable .cool path or path::/group, relative to the working directory or visible on the backend.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Default creation can truncate an existing file. Use a fresh destination unless you intend replacement.\nExample: result.cool"
        },
        {
          "id": "metadata",
          "label": "User metadata",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -297,
            "prefix": "--metadata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Embed the contents of a JSON file as the collection's user metadata.\nValue: A staged JSON document readable in the execution environment.\nIf omitted: No user metadata file is supplied.\nConditions: Use info --metadata to read this object later.\nExample: metadata.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--metadata"
          }
        },
        {
          "id": "assembly",
          "label": "Assembly label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--assembly",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Store the assembly identifier with the matrix.\nValue: An identifying text label; it does not load a reference.\nIf omitted: No explicit assembly name is supplied.\nConditions: Use a label consistent with the chromosome coordinates supplied.\nExample: example",
          "taffish:cli": {
            "origin": "local",
            "long": "--assembly"
          }
        },
        {
          "id": "chrom1",
          "label": "First chromosome column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -295,
            "prefix": "--chrom1"
          },
          "doc": "Purpose: Locate the chromosome of the first contact end.\nValue: One-based input field number. Accepted spellings: --chrom1, -c1.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Count columns in the actual pairs table, including the read ID if present.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--chrom1",
            "short": "-c1"
          }
        },
        {
          "id": "pos1",
          "label": "First position column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -294,
            "prefix": "--pos1"
          },
          "doc": "Purpose: Locate the genomic position of the first contact end.\nValue: One-based input field number, independent of the coordinate origin. Accepted spellings: --pos1, -p1.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Use the coordinate convention of the input; see --zero-based.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--pos1",
            "short": "-p1"
          }
        },
        {
          "id": "chrom2",
          "label": "Second chromosome column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -293,
            "prefix": "--chrom2"
          },
          "doc": "Purpose: Locate the chromosome of the second contact end.\nValue: One-based input field number. Accepted spellings: --chrom2, -c2.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: The tabix index identifies the first end; give the actual columns for the second end.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "long": "--chrom2",
            "short": "-c2"
          }
        },
        {
          "id": "pos2",
          "label": "Second position column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -292,
            "prefix": "--pos2"
          },
          "doc": "Purpose: Locate the second end's coordinate in the input records.\nValue: One-based input field number. Accepted spellings: --pos2, -p2.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Column numbering stays one-based even when genomic positions are zero-based.\nExample: 5",
          "taffish:cli": {
            "origin": "local",
            "long": "--pos2",
            "short": "-p2"
          }
        },
        {
          "id": "zero_based",
          "label": "Zero-based positions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -291,
            "prefix": "--zero-based"
          },
          "doc": "Purpose: Interpret contact positions using a zero origin.\nValue: A switch with no value. Accepted spellings: --zero-based, -0.\nIf omitted: Leave this switch off.\nConditions: Set only when the coordinate values start at zero, independently of the field numbers.\nExample: Enable --zero-based for zero-origin position values.",
          "taffish:cli": {
            "origin": "local",
            "long": "--zero-based",
            "short": "-0"
          }
        },
        {
          "id": "comment_char",
          "label": "Comment prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -290,
            "prefix": "--comment-char",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the character marking input header or comment lines.\nValue: A single character used at the start of a line.\nIf omitted: The installed 0.10.4 parser uses '#'.\nConditions: Use a prefix that cannot begin an ordinary data row.\nExample: #",
          "taffish:cli": {
            "origin": "local",
            "long": "--comment-char"
          }
        },
        {
          "id": "no_symmetric_upper",
          "label": "Square storage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -289,
            "prefix": "--no-symmetric-upper"
          },
          "doc": "Purpose: Store the two triangles as independently supplied data.\nValue: A switch with no value. Accepted spellings: --no-symmetric-upper, -N.\nIf omitted: Leave this switch off.\nConditions: Use when a lower-triangle value is independent of its upper counterpart. Compare storage-mode and the raw pixels.\nExample: Enable --no-symmetric-upper for the two rows in square.coo.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-symmetric-upper",
            "short": "-N"
          }
        },
        {
          "id": "input_copy_status",
          "label": "Copy status of input rows",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "unique",
                "duplex"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -288,
            "prefix": "--input-copy-status"
          },
          "doc": "Purpose: Decide how lower-triangle input is handled in symmetric-upper storage.\nValue: unique represents one observation per contact and reflects reversed pairs. duplex represents mirrored input and drops lower entries.\nIf omitted: The installed 0.10.4 parser uses 'unique'.\nConditions: For independently valued upper and lower triangles select square storage.\nExample: unique",
          "taffish:cli": {
            "origin": "local",
            "long": "--input-copy-status"
          }
        },
        {
          "id": "field",
          "label": "Quantitative field",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -287,
            "prefix": "--field",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the numeric pixel field to ingest or aggregate.\nValue: One name=column[:dtype=type] specification using one-based input columns. The pairs reader additionally accepts agg=method.\nIf omitted: Store the number of input contacts in each pixel.\nConditions: One occurrence is bound here. For several fields repeat the native flag separately.\nExample: signal=6:dtype=float,agg=sum",
          "taffish:cli": {
            "origin": "local",
            "long": "--field"
          }
        },
        {
          "id": "chunksize",
          "label": "Chunk size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -286,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Control how many records are processed together.\nValue: Integer count of rows, pixels or contacts for this command; not a size in bytes. Accepted spellings: --chunksize, -c.\nIf omitted: The installed 0.10.4 parser uses 15000000.\nConditions: Large chunks increase memory demand. Use a positive count for data processing.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize",
            "short": "-c"
          }
        },
        {
          "id": "mergebuf",
          "label": "Merge buffer",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -285,
            "prefix": "--mergebuf"
          },
          "doc": "Purpose: Limit the number of pixel records buffered in a merge epoch.\nValue: Integer number of pixel records.\nIf omitted: Use the input chunk size as the number of buffered pixel records.\nConditions: This applies when temporary partial coolers are merged.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "long": "--mergebuf"
          }
        },
        {
          "id": "max_merge",
          "label": "Merge fan-in",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -284,
            "prefix": "--max-merge"
          },
          "doc": "Purpose: Limit how many intermediate chunks are combined in a single pass.\nValue: An integer number of chunks.\nIf omitted: The installed 0.10.4 parser uses 200.\nConditions: This controls external merging of unordered input.\nExample: 20",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-merge"
          }
        },
        {
          "id": "temp_dir",
          "label": "Temporary directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": -283,
            "prefix": "--temp-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where partial matrices are written during ingestion.\nValue: A backend-visible writable directory path; a literal dash asks for the platform temp directory.\nIf omitted: Use the native ingest routine's temporary location near the output; a dash requests the platform temporary directory.\nConditions: Allow enough space for temporary partial matrices.\nExample: -",
          "taffish:cli": {
            "origin": "local",
            "long": "--temp-dir"
          }
        },
        {
          "id": "no_delete_temp",
          "label": "Keep temporary files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -282,
            "prefix": "--no-delete-temp"
          },
          "doc": "Purpose: Retain temporary partial matrices after the operation.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: Inspect the chosen temporary location. This can leave files outside the result directory.\nExample: Enable --no-delete-temp when inspecting the intermediate chunks.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-delete-temp"
          }
        },
        {
          "id": "storage_options",
          "label": "HDF5 storage options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -281,
            "prefix": "--storage-options",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass dataset filter settings to HDF5.\nValue: One comma-separated key=value token. The release parses values before passing them to h5py.\nIf omitted: No explicit value is supplied for this option.\nConditions: The installed HDF5 filter must support the requested combination.\nExample: compression=gzip,compression_opts=4",
          "taffish:cli": {
            "origin": "local",
            "long": "--storage-options"
          }
        },
        {
          "id": "append",
          "label": "Append collection",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -280,
            "prefix": "--append"
          },
          "doc": "Purpose: Open the output file for additional collections.\nValue: A switch with no value. Accepted spellings: --append, -a.\nIf omitted: Leave this switch off.\nConditions: Use a distinct group URI to retain other collections; a colliding group may still be replaced.\nExample: Enable --append for another group in a writable .mcool file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--append",
            "short": "-a"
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
            "position": -279,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Inspect the count or other requested quantitative fields in the output matrix.",
          "outputBinding": {
            "glob": [
              "*.cool"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "A dash at the data-file position reads a finite tab-delimited stream supplied by the caller. Use the named File for a conventional CWL file-input job."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Only one occurrence of --field is bound. Repeat the option manually to supply several values."
        ],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "bins"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "stream"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "field"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-bins",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "bins"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "bins_spec"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation for the native bins argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-bins",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "bins"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bins_spec"
                  }
                }
              ]
            },
            "doc": "Provide the required native bins argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "one-pairs-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "pairs_path"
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
            "doc": "Choose one representation for the native pairs_path argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-pairs-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "pairs_path"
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
            "doc": "Provide the required native pairs_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "cool_path"
              }
            },
            "doc": "Provide the required native cool_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-chrom1",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "chrom1"
              }
            },
            "doc": "Provide the required native chrom1 argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-pos1",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "pos1"
              }
            },
            "doc": "Provide the required native pos1 argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-chrom2",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "chrom2"
              }
            },
            "doc": "Provide the required native chrom2 argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-pos2",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "pos2"
              }
            },
            "doc": "Provide the required native pos2 argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "one-based-chrom1",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "chrom1"
              },
              "value": 1
            },
            "doc": "A column number identifies a field starting at one.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                    "input": "chrom1"
                  }
                }
              ]
            }
          },
          {
            "key": "one-based-pos1",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "pos1"
              },
              "value": 1
            },
            "doc": "A column number identifies a field starting at one.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                    "input": "pos1"
                  }
                }
              ]
            }
          },
          {
            "key": "one-based-chrom2",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "chrom2"
              },
              "value": 1
            },
            "doc": "A column number identifies a field starting at one.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                    "input": "chrom2"
                  }
                }
              ]
            }
          },
          {
            "key": "one-based-pos2",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "pos2"
              },
              "value": 1
            },
            "doc": "A column number identifies a field starting at one.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                    "input": "pos2"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "bins"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "stream"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "field"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "append"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/cload-pairs",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "file",
            "label": "Bin a text contact list",
            "doc": "Choose the four one-based column numbers following the read ID. Twenty-eight unsorted records can be binned into five stored pixels in pairs.cool.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bins"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "stream"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "field"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the four one-based column numbers following the read ID. Twenty-eight unsorted records can be binned into five stored pixels in pairs.cool.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins"
                    },
                    "value": {
                      "class": "File",
                      "location": "bins.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "pairs_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": "pairs.cool"
                  },
                  {
                    "ref": {
                      "input": "chrom1"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "pos1"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "chrom2"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "pos2"
                    },
                    "value": 5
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins_spec"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pairs_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos2"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/cload-pairs",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "stdin",
            "label": "Bin a contact stream",
            "doc": "Supply finite pairs on stdin and make /fixtures/chrom.sizes available for the 2 bp grid. Inspect the count column in stream-pairs.cool.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Provide finite input through the calling environment; this form does not synthesize a producer or CWL file redirection."
            },
            "inputs": [
              {
                "input": "bins_spec"
              },
              {
                "input": "stream"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              },
              {
                "input": "bins"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "field"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins_spec"
              },
              {
                "input": "stream"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply finite pairs on stdin and make /fixtures/chrom.sizes available for the 2 bp grid. Inspect the count column in stream-pairs.cool.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "contacts.pairs"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins_spec"
                    },
                    "value": "/fixtures/chrom.sizes:2"
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": "stream-pairs.cool"
                  },
                  {
                    "ref": {
                      "input": "chrom1"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "pos1"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "chrom2"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "pos2"
                    },
                    "value": 5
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
                      "op": "defined",
                      "ref": {
                        "input": "bins_spec"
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
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos2"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/cload-stdin",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Inspect the count or other requested quantitative fields in the output matrix.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "One occurrence of each repeatable option is bound here: --field. Additional occurrences require a manual invocation. The named forms describe the documented tasks."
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
      "id": "#cload-tabix",
      "class": "CommandLineTool",
      "label": "cooler cload tabix",
      "doc": "Provide positionally sorted BGZF contacts with their adjacent .tbi. Fields 4 and 5 describe the second end. Inspect tabix.cool.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "cload",
        "tabix"
      ],
      "inputs": [
        {
          "id": "bins",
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
          "doc": "Purpose: Define how genomic positions map to matrix rows and columns.\nValue: A staged BED-like table with chromosome, zero-based start and exclusive end in genome order.\nIf omitted: Supply the alternative backend-visible sizes path with a bin width.\nConditions: For fixed bins from chromosome lengths select the alternate chromsizes:width argument.\nExample: bins.bed"
        },
        {
          "id": "bins_spec",
          "label": "Chromosome sizes and width",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Generate equal-width bins while reading contacts or pixels.\nValue: One backend-visible two-column chromosome-sizes path, a colon and a positive width in base pairs.\nIf omitted: Supply the alternative staged BED bin table.\nConditions: The sizes file must be accessible at the literal path. The final bin may be shorter.\nExample: /fixtures/chrom.sizes:2"
        },
        {
          "id": "pairs_path",
          "label": "Contact records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read pairs whose ends will be assigned to bins or sorted.\nValue: A positionally sorted BGZF contacts file with its .tbi index.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Tabix must index the first end; the second end uses the selected column numbers.\nExample: sorted.pairs.gz",
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        },
        {
          "id": "cool_path",
          "label": "Output matrix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the new Cooler collection to this location.\nValue: One writable .cool path or path::/group, relative to the working directory or visible on the backend.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Default creation can truncate an existing file. Use a fresh destination unless you intend replacement.\nExample: result.cool"
        },
        {
          "id": "metadata",
          "label": "User metadata",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -297,
            "prefix": "--metadata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Embed the contents of a JSON file as the collection's user metadata.\nValue: A staged JSON document readable in the execution environment.\nIf omitted: No user metadata file is supplied.\nConditions: Use info --metadata to read this object later.\nExample: metadata.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--metadata"
          }
        },
        {
          "id": "assembly",
          "label": "Assembly label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--assembly",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Store the assembly identifier with the matrix.\nValue: An identifying text label; it does not load a reference.\nIf omitted: No explicit assembly name is supplied.\nConditions: Use a label consistent with the chromosome coordinates supplied.\nExample: example",
          "taffish:cli": {
            "origin": "local",
            "long": "--assembly"
          }
        },
        {
          "id": "nproc",
          "label": "Worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -295,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Choose the number of parallel workers requested for this operation.\nValue: Integer number of processes or sort workers. Accepted spellings: --nproc, -p.\nIf omitted: The installed 0.10.4 parser uses 8.\nConditions: One is appropriate for the small fixture. Balancing inside zoomify has a separate worker setting.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "chrom2",
          "label": "Second chromosome column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -294,
            "prefix": "--chrom2"
          },
          "doc": "Purpose: Locate the chromosome of the second contact end.\nValue: One-based input field number. Accepted spellings: --chrom2, -c2.\nIf omitted: The installed 0.10.4 parser uses 4.\nConditions: The tabix index identifies the first end; give the actual columns for the second end.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "long": "--chrom2",
            "short": "-c2"
          }
        },
        {
          "id": "pos2",
          "label": "Second position column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -293,
            "prefix": "--pos2"
          },
          "doc": "Purpose: Locate the second end's coordinate in the input records.\nValue: One-based input field number. Accepted spellings: --pos2, -p2.\nIf omitted: The installed 0.10.4 parser uses 5.\nConditions: Column numbering stays one-based even when genomic positions are zero-based.\nExample: 5",
          "taffish:cli": {
            "origin": "local",
            "long": "--pos2",
            "short": "-p2"
          }
        },
        {
          "id": "zero_based",
          "label": "Zero-based positions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -292,
            "prefix": "--zero-based"
          },
          "doc": "Purpose: Interpret contact positions using a zero origin.\nValue: A switch with no value. Accepted spellings: --zero-based, -0.\nIf omitted: Leave this switch off.\nConditions: Set only when the coordinate values start at zero, independently of the field numbers.\nExample: Enable --zero-based for zero-origin position values.",
          "taffish:cli": {
            "origin": "local",
            "long": "--zero-based",
            "short": "-0"
          }
        },
        {
          "id": "max_split",
          "label": "Chromosome partitions",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -291,
            "prefix": "--max-split"
          },
          "doc": "Purpose: Bound the number of pieces assigned from each chromosome.\nValue: Integer maximum number of splits per chromosome. Accepted spellings: --max-split, -s.\nIf omitted: The installed 0.10.4 parser uses 2.\nConditions: Applies to indexed contact-list input.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-split",
            "short": "-s"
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
            "position": -290,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read the resulting matrix's pixel table, checking the two coordinate fields and origin.",
          "outputBinding": {
            "glob": [
              "*.cool"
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "bins"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "max_split"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-bins",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "bins"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "bins_spec"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation for the native bins argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-bins",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "bins"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bins_spec"
                  }
                }
              ]
            },
            "doc": "Provide the required native bins argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-pairs-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "pairs_path"
              }
            },
            "doc": "Provide the required native pairs_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "cool_path"
              }
            },
            "doc": "Provide the required native cool_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "one-based-chrom2",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "chrom2"
              },
              "value": 1
            },
            "doc": "A column number identifies a field starting at one.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                    "input": "chrom2"
                  }
                }
              ]
            }
          },
          {
            "key": "one-based-pos2",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "pos2"
              },
              "value": 1
            },
            "doc": "A column number identifies a field starting at one.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                    "input": "pos2"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "bins"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "max_split"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/cload-tabix",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "indexed",
            "label": "Bin Tabix-indexed pairs",
            "doc": "Provide positionally sorted BGZF contacts with their adjacent .tbi. Fields 4 and 5 describe the second end. Inspect tabix.cool.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bins"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "max_split"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide positionally sorted BGZF contacts with their adjacent .tbi. Fields 4 and 5 describe the second end. Inspect tabix.cool.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins"
                    },
                    "value": {
                      "class": "File",
                      "location": "bins.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "pairs_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "sorted.pairs.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": "tabix.cool"
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "chrom2"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "pos2"
                    },
                    "value": 5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-indexed",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins_spec"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pairs_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/cload-tabix",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Read the resulting matrix's pixel table, checking the two coordinate fields and origin.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#coarsen",
      "class": "CommandLineTool",
      "label": "cooler coarsen",
      "doc": "Pool 2-by-2 neighborhoods within each chromosome block. coarse.cool has 4 bp bins and preserves the stored sum under count summation.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "coarsen"
      ],
      "inputs": [
        {
          "id": "cool_uri",
          "label": "Contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the matrix supplying bins, pixels and attributes.\nValue: A staged root .cool file.\nIf omitted: Use the alternative group URI. A matrix is required except for help.\nConditions: For a group in a multiresolution file use the separate native URI field.\nExample: matrix.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix or group URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an HDF5 group using its exact backend-visible location.\nValue: One path or file::/group token. A bare file addresses its root.\nIf omitted: Use the alternate staged file where available. For balancing calculations, supply the writable URI.\nConditions: Make the file available at this location before launch. No File staging or URI construction is performed for this text.\nExample: /fixtures/multi.mcool::/resolutions/4"
        },
        {
          "id": "factor",
          "label": "Coarsening factor",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -299,
            "prefix": "--factor"
          },
          "doc": "Purpose: Pool neighboring bins independently within each chromosome block.\nValue: Integer number of adjacent base bins to combine along each axis. Accepted spellings: --factor, -k.\nIf omitted: The installed 0.10.4 parser uses 2.\nConditions: Use a compatible fixed bin size; this does not change total count when aggregating by sum.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--factor",
            "short": "-k"
          }
        },
        {
          "id": "nproc",
          "label": "Worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -298,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Choose the number of parallel workers requested for this operation.\nValue: Integer number of processes or sort workers. Accepted spellings: --nproc, -n, -p.\nIf omitted: The installed 0.10.4 parser uses 1.\nConditions: One is appropriate for the small fixture. Balancing inside zoomify has a separate worker setting.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "chunksize",
          "label": "Chunk size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -297,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Control how many records are processed together.\nValue: Integer count of rows, pixels or contacts for this command; not a size in bytes. Accepted spellings: --chunksize, -c.\nIf omitted: The installed 0.10.4 parser uses 10000000.\nConditions: Large chunks increase memory demand. Use a positive count for data processing.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize",
            "short": "-c"
          }
        },
        {
          "id": "field",
          "label": "Quantitative field",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--field",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the numeric pixel field to ingest or aggregate.\nValue: One stored value column, optionally followed by :dtype=type,agg=method.\nIf omitted: Aggregate count using the normal sum behavior.\nConditions: One occurrence is bound here. For several fields repeat the native flag separately.\nExample: count:dtype=float",
          "taffish:cli": {
            "origin": "local",
            "long": "--field"
          }
        },
        {
          "id": "out",
          "label": "Output location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -295,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the file in which the command writes its result.\nValue: One writable path, relative to the work directory or visible to the backend. Accepted spellings: --out, -o.\nIf omitted: The native operation requires an output location.\nConditions: May be a file::/group URI. Choose --append to preserve other groups in an existing destination.\nExample: coarse.cool",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-o"
          }
        },
        {
          "id": "append",
          "label": "Append collection",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -294,
            "prefix": "--append"
          },
          "doc": "Purpose: Open the output file for additional collections.\nValue: A switch with no value. Accepted spellings: --append, -a.\nIf omitted: Leave this switch off.\nConditions: Use a distinct group URI to retain other collections; a colliding group may still be replaced.\nExample: Enable --append for another group in a writable .mcool file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--append",
            "short": "-a"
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
            "position": -293,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Inspect the new resolution and raw pixel counts in the output file or named group.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Only one occurrence of --field is bound. Repeat the option manually to supply several values."
        ],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "cool_uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "factor"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "field"
              },
              {
                "input": "out"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-uri",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_uri"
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
            "doc": "Choose one representation for the native cool_uri argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-cool-uri",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_uri"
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
            "doc": "Provide the required native cool_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-out",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "doc": "Provide the required native out argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "cool_uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "factor"
              },
              {
                "input": "nproc"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "field"
              },
              {
                "input": "out"
              },
              {
                "input": "append"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/coarsen",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "pool",
            "label": "Aggregate fixed bins",
            "doc": "Pool 2-by-2 neighborhoods within each chromosome block. coarse.cool has 4 bp bins and preserves the stored sum under count summation.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "factor"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "field"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "factor"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pool 2-by-2 neighborhoods within each chromosome block. coarse.cool has 4 bp bins and preserves the stored sum under count summation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "factor"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "coarse.cool"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pool",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                        "input": "out"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/coarsen",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Inspect the new resolution and raw pixel counts in the output file or named group.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "One occurrence of each repeatable option is bound here: --field. Additional occurrences require a manual invocation. The named forms describe the documented tasks."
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
      "id": "#csort",
      "class": "CommandLineTool",
      "label": "cooler csort",
      "doc": "Supply chromosome order and the four one-based column numbers. Explicitly select the packaged Tabix indexer. Collect sorted.pairs.gz and sorted.pairs.gz.tbi together.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "csort"
      ],
      "inputs": [
        {
          "id": "pairs_path",
          "label": "Contact records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read pairs whose ends will be assigned to bins or sorted.\nValue: A staged pairs file in the format required by the selected reader.\nIf omitted: Select the dash for a finite stdin stream instead, or provide this file.\nConditions: Chromosome names and ordering must agree with the bin definition or sorting list.\nExample: contacts.pairs"
        },
        {
          "id": "stream",
          "label": "Read records from stdin",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-"
          },
          "doc": "Purpose: Pass a literal dash in the data-file position.\nValue: A switch emitting the positional token -.\nIf omitted: Supply a named data file; omission does not connect stdin.\nConditions: Provide a finite stream in the format required by the selected command. The form does not open a pipe.\nExample: Enable the dash and provide the rows from contacts.pairs."
        },
        {
          "id": "chromosomes_path",
          "label": "Chromosome order",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Order the two ends consistently when sorting each contact.\nValue: A staged list of chromosome names in order; additional columns such as chromosome length are accepted.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Contacts on names absent from the list are dropped.\nExample: chrom.sizes"
        },
        {
          "id": "chrom1",
          "label": "First chromosome column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -298,
            "prefix": "--chrom1"
          },
          "doc": "Purpose: Locate the chromosome of the first contact end.\nValue: One-based input field number. Accepted spellings: --chrom1, -c1.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Count columns in the actual pairs table, including the read ID if present.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--chrom1",
            "short": "-c1"
          }
        },
        {
          "id": "chrom2",
          "label": "Second chromosome column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -297,
            "prefix": "--chrom2"
          },
          "doc": "Purpose: Locate the chromosome of the second contact end.\nValue: One-based input field number. Accepted spellings: --chrom2, -c2.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: The tabix index identifies the first end; give the actual columns for the second end.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "long": "--chrom2",
            "short": "-c2"
          }
        },
        {
          "id": "pos1",
          "label": "First position column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--pos1"
          },
          "doc": "Purpose: Locate the genomic position of the first contact end.\nValue: One-based input field number, independent of the coordinate origin. Accepted spellings: --pos1, -p1.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Use the coordinate convention of the input; see --zero-based.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--pos1",
            "short": "-p1"
          }
        },
        {
          "id": "pos2",
          "label": "Second position column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -295,
            "prefix": "--pos2"
          },
          "doc": "Purpose: Locate the second end's coordinate in the input records.\nValue: One-based input field number. Accepted spellings: --pos2, -p2.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Column numbering stays one-based even when genomic positions are zero-based.\nExample: 5",
          "taffish:cli": {
            "origin": "local",
            "long": "--pos2",
            "short": "-p2"
          }
        },
        {
          "id": "index",
          "label": "Pairs index type",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "tabix",
                "pairix"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -294,
            "prefix": "--index"
          },
          "doc": "Purpose: Choose positional Tabix sorting or block sorting for Pairix.\nValue: tabix makes a .tbi companion. pairix requests a Pairix binary and .px2 index. Accepted spellings: --index, -i.\nIf omitted: The installed 0.10.4 parser uses 'pairix'.\nConditions: Only the tabix indexer is present. This release checks the indexer before entering flip-only mode.\nExample: tabix",
          "taffish:cli": {
            "origin": "local",
            "long": "--index",
            "short": "-i"
          }
        },
        {
          "id": "flip_only",
          "label": "Reorient pairs only",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -293,
            "prefix": "--flip-only"
          },
          "doc": "Purpose: Write contacts with consistently ordered mates to stdout.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: This skips the sort and index steps but the CLI first checks that the selected indexer exists. Explicitly select tabix in this image.\nExample: Enable --flip-only to inspect a finite input stream.",
          "taffish:cli": {
            "origin": "local",
            "long": "--flip-only"
          }
        },
        {
          "id": "nproc",
          "label": "Worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -292,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Choose the number of parallel workers requested for this operation.\nValue: Integer number of processes or sort workers. Accepted spellings: --nproc, -p.\nIf omitted: The installed 0.10.4 parser uses 8.\nConditions: One is appropriate for the small fixture. Balancing inside zoomify has a separate worker setting.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "zero_based",
          "label": "Zero-based index coordinates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -291,
            "prefix": "--zero-based"
          },
          "doc": "Purpose: Tell the indexer that positions in the sorted data start at zero.\nValue: A switch with no value. Accepted spellings: --zero-based, -0.\nIf omitted: Leave this switch off.\nConditions: The indexing command receives -0. Position values are not rewritten during flipping or sorting.\nExample: Enable --zero-based for a zero-origin contact list.",
          "taffish:cli": {
            "origin": "local",
            "long": "--zero-based",
            "short": "-0"
          }
        },
        {
          "id": "sep",
          "label": "Input separator",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -290,
            "prefix": "--sep",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the delimiter used to split the raw contacts fields.\nValue: A delimiter character in a single argument.\nIf omitted: The installed 0.10.4 parser uses '\\\\t'.\nConditions: It must agree with the actual contact input.\nExample: A tab character for a tab-separated pairs file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sep"
          }
        },
        {
          "id": "comment_char",
          "label": "Comment prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -289,
            "prefix": "--comment-char",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the character marking input header or comment lines.\nValue: A single character used at the start of a line.\nIf omitted: The installed 0.10.4 parser uses '#'.\nConditions: Use a prefix that cannot begin an ordinary data row.\nExample: #",
          "taffish:cli": {
            "origin": "local",
            "long": "--comment-char"
          }
        },
        {
          "id": "sort_options",
          "label": "Additional sort options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -288,
            "prefix": "--sort-options",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply the extra arguments parsed by the native sort stage.\nValue: One string token that the CLI splits into sort words.\nIf omitted: Use the native automatically selected sort options.\nConditions: The supplied options replace the release's automatically chosen parallel and buffer options.\nExample: -s",
          "taffish:cli": {
            "origin": "local",
            "long": "--sort-options"
          }
        },
        {
          "id": "out",
          "label": "Output location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -287,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the file in which the command writes its result.\nValue: One writable path, relative to the work directory or visible to the backend. Accepted spellings: --out, -o.\nIf omitted: Construct a .possrt or .blksrt filename from the named input. An indexed stdin stream requires an explicit name.\nConditions: The Tabix branch creates a .tbi beside the compressed result. A stream used for indexing needs an output name.\nExample: sorted.pairs.gz",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-o"
          }
        },
        {
          "id": "strand1",
          "label": "Legacy first strand column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -286,
            "prefix": "--strand1"
          },
          "doc": "Purpose: Accept the deprecated first-strand column option.\nValue: A one-based column number in legacy calls. Accepted spellings: --strand1, -s1.\nIf omitted: Ignore the deprecated strand-column setting.\nConditions: The release builds its flip and sort field map from the chromosome and position columns.\nExample: 6",
          "taffish:cli": {
            "origin": "local",
            "long": "--strand1",
            "short": "-s1"
          }
        },
        {
          "id": "strand2",
          "label": "Legacy second strand column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -285,
            "prefix": "--strand2"
          },
          "doc": "Purpose: Accept the deprecated second-strand column option.\nValue: A one-based column number in legacy calls. Accepted spellings: --strand2, -s2.\nIf omitted: Ignore the deprecated strand-column setting.\nConditions: The release builds its flip and sort field map from the chromosome and position columns.\nExample: 7",
          "taffish:cli": {
            "origin": "local",
            "long": "--strand2",
            "short": "-s2"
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
            "position": -284,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Retrieve the compressed pairs file and adjacent .tbi for the Tabix route. Flip-only writes text to stdout.",
          "outputBinding": {
            "glob": [
              "*.gz",
              "*.tbi",
              "*.px2"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "A dash at the data-file position reads a finite tab-delimited stream supplied by the caller. Use the named File for a conventional CWL file-input job."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "pairs_path"
              },
              {
                "input": "stream"
              },
              {
                "input": "chromosomes_path"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos1"
              },
              {
                "input": "pos2"
              },
              {
                "input": "index"
              },
              {
                "input": "flip_only"
              },
              {
                "input": "nproc"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "sep"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "sort_options"
              },
              {
                "input": "out"
              },
              {
                "input": "strand1"
              },
              {
                "input": "strand2"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-pairs-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "pairs_path"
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
            "doc": "Choose one representation for the native pairs_path argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-pairs-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "pairs_path"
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
            "doc": "Provide the required native pairs_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-chromosomes-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "chromosomes_path"
              }
            },
            "doc": "Provide the required native chromosomes_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-chrom1",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "chrom1"
              }
            },
            "doc": "Provide the required native chrom1 argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-chrom2",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "chrom2"
              }
            },
            "doc": "Provide the required native chrom2 argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-pos1",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "pos1"
              }
            },
            "doc": "Provide the required native pos1 argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-pos2",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "pos2"
              }
            },
            "doc": "Provide the required native pos2 argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "one-based-chrom1",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "chrom1"
              },
              "value": 1
            },
            "doc": "A column number identifies a field starting at one.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                    "input": "chrom1"
                  }
                }
              ]
            }
          },
          {
            "key": "one-based-pos1",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "pos1"
              },
              "value": 1
            },
            "doc": "A column number identifies a field starting at one.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                    "input": "pos1"
                  }
                }
              ]
            }
          },
          {
            "key": "one-based-chrom2",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "chrom2"
              },
              "value": 1
            },
            "doc": "A column number identifies a field starting at one.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                    "input": "chrom2"
                  }
                }
              ]
            }
          },
          {
            "key": "one-based-pos2",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "pos2"
              },
              "value": 1
            },
            "doc": "A column number identifies a field starting at one.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                    "input": "pos2"
                  }
                }
              ]
            }
          },
          {
            "key": "stream-index-name",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "doc": "Name the output when indexing stdin.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "flip_only"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "flip_only"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "pairs_path"
              },
              {
                "input": "stream"
              },
              {
                "input": "chromosomes_path"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos1"
              },
              {
                "input": "pos2"
              },
              {
                "input": "index"
              },
              {
                "input": "flip_only"
              },
              {
                "input": "nproc"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "sep"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "sort_options"
              },
              {
                "input": "out"
              },
              {
                "input": "strand1"
              },
              {
                "input": "strand2"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/csort",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "tabix",
            "label": "Sort and index contacts",
            "doc": "Supply chromosome order and the four one-based column numbers. Explicitly select the packaged Tabix indexer. Collect sorted.pairs.gz and sorted.pairs.gz.tbi together.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pairs_path"
              },
              {
                "input": "chromosomes_path"
              },
              {
                "input": "index"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              },
              {
                "input": "stream"
              },
              {
                "input": "flip_only"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "sep"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "sort_options"
              },
              {
                "input": "strand1"
              },
              {
                "input": "strand2"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "pairs_path"
              },
              {
                "input": "chromosomes_path"
              },
              {
                "input": "index"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply chromosome order and the four one-based column numbers. Explicitly select the packaged Tabix indexer. Collect sorted.pairs.gz and sorted.pairs.gz.tbi together.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pairs_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "chromosomes_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "chrom.sizes"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": "tabix"
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "sorted.pairs.gz"
                  },
                  {
                    "ref": {
                      "input": "chrom1"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "pos1"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "chrom2"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "pos2"
                    },
                    "value": 5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tabix",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pairs_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chromosomes_path"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "index"
                          },
                          "value": "tabix"
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos2"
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
                              "input": "flip_only"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "flip_only"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/csort",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "flip",
            "label": "Flip mates from stdin",
            "doc": "Supply a finite stream and chromosome order. Oriented contacts go to stdout without sorting or a new index.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Provide finite input through the calling environment; this form does not synthesize a producer or CWL file redirection."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "chromosomes_path"
              },
              {
                "input": "index"
              },
              {
                "input": "flip_only"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "nproc"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "sep"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "sort_options"
              },
              {
                "input": "out"
              },
              {
                "input": "strand1"
              },
              {
                "input": "strand2"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "stream"
              },
              {
                "input": "chromosomes_path"
              },
              {
                "input": "index"
              },
              {
                "input": "flip_only"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a finite stream and chromosome order. Oriented contacts go to stdout without sorting or a new index.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "contacts.pairs"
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
                      "input": "chromosomes_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "chrom.sizes"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": "tabix"
                  },
                  {
                    "ref": {
                      "input": "flip_only"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chrom1"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "pos1"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "chrom2"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "pos2"
                    },
                    "value": 5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-flip",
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
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chromosomes_path"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "flip_only"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "flip_only"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos2"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "index"
                          },
                          "value": "tabix"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/csort-flip",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "stream-index",
            "label": "Index a pairs stream",
            "doc": "Indexing stdin needs an explicit output name. The Tabix route writes stream.gz and stream.gz.tbi.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Provide finite input through the calling environment; this form does not synthesize a producer or CWL file redirection."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "chromosomes_path"
              },
              {
                "input": "index"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              },
              {
                "input": "pairs_path"
              },
              {
                "input": "flip_only"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "sep"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "sort_options"
              },
              {
                "input": "strand1"
              },
              {
                "input": "strand2"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "stream"
              },
              {
                "input": "chromosomes_path"
              },
              {
                "input": "index"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Indexing stdin needs an explicit output name. The Tabix route writes stream.gz and stream.gz.tbi.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "contacts.pairs"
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
                      "input": "chromosomes_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "chrom.sizes"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": "tabix"
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "stream.gz"
                  },
                  {
                    "ref": {
                      "input": "chrom1"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "pos1"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "chrom2"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "pos2"
                    },
                    "value": 5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stream-index",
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
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chromosomes_path"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "index"
                          },
                          "value": "tabix"
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos2"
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
                              "input": "flip_only"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "flip_only"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/csort-stdin",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "pairix",
            "label": "Identify the default Pairix sorting route",
            "doc": "When no index is selected this command needs the separate pairix executable. It is absent in the released image. The native preflight reports the missing command, including with --flip-only. Select tabix for a runnable sorting or flip-only task.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pairs_path"
              },
              {
                "input": "chromosomes_path"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              },
              {
                "input": "stream"
              },
              {
                "input": "index"
              },
              {
                "input": "flip_only"
              },
              {
                "input": "zero_based"
              },
              {
                "input": "sep"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "sort_options"
              },
              {
                "input": "strand1"
              },
              {
                "input": "strand2"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "pairs_path"
              },
              {
                "input": "chromosomes_path"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              },
              {
                "input": "chrom1"
              },
              {
                "input": "pos1"
              },
              {
                "input": "chrom2"
              },
              {
                "input": "pos2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "When no index is selected this command needs the separate pairix executable. It is absent in the released image. The native preflight reports the missing command, including with --flip-only. Select tabix for a runnable sorting or flip-only task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pairs_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "chromosomes_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "chrom.sizes"
                    }
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "block.gz"
                  },
                  {
                    "ref": {
                      "input": "chrom1"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "pos1"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "chrom2"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "pos2"
                    },
                    "value": 5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pairix",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pairs_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chromosomes_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chrom2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pos2"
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
                              "input": "flip_only"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "flip_only"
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
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "index"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "index"
                          },
                          "value": "pairix"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/pairix-default",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Retrieve the compressed pairs file and adjacent .tbi for the Tabix route. Flip-only writes text to stdout.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#digest",
      "class": "CommandLineTool",
      "label": "cooler digest",
      "doc": "Read the indexed FASTA and chromosome lengths in output order. With the synthetic no-site sequence the BED contains one interval per chromosome.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "digest"
      ],
      "inputs": [
        {
          "id": "chromsizes",
          "label": "Chromosome lengths",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set chromosome names, lengths and iteration order.\nValue: A staged two-column table, one chromosome and length in base pairs per row.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Names must match any FASTA records or contact coordinates in this task.\nExample: chrom.sizes"
        },
        {
          "id": "fasta",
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
          "doc": "Purpose: Find the sequence records for the named chromosomes.\nValue: A staged uncompressed FASTA file. A directory can be supplied using the alternate field.\nIf omitted: Supply the alternative FASTA directory.\nConditions: The packaged reader uses a .fai index; provide the adjacent index when the staged source is read-only.\nExample: reference.fa",
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "fasta_dir",
          "label": "Reference FASTA directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the chromosome records across FASTA files in one directory.\nValue: A staged directory containing *.fa or *.fasta files and their usable .fai indexes.\nIf omitted: Supply the alternative FASTA file.\nConditions: The native scan is not recursive. Match chromosome IDs across the files and the sizes table.\nExample: fasta-dir"
        },
        {
          "id": "enzyme",
          "label": "Digest enzyme name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the recognized restriction-fragment partition for the reference.\nValue: A name recognized by the installed Biopython enzyme dictionary.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Use the same reference and chromosome IDs as the sizes table.\nExample: DpnII"
        },
        {
          "id": "out",
          "label": "Output location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -297,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the file in which the command writes its result.\nValue: One writable path, relative to the work directory or visible to the backend. Accepted spellings: --out, -o.\nIf omitted: Write the normal result to stdout.\nConditions: Use a new name when existing output must be preserved.\nExample: frags.bed",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-o"
          }
        },
        {
          "id": "header",
          "label": "Header row",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--header"
          },
          "doc": "Purpose: Write the output column names before the data rows.\nValue: A switch with no value. Accepted spellings: --header, -H.\nIf omitted: Leave this switch off.\nConditions: This adds a header to the tab-delimited result.\nExample: Enable --header when a downstream reader expects names.",
          "taffish:cli": {
            "origin": "local",
            "long": "--header",
            "short": "-H"
          }
        },
        {
          "id": "rel_ids",
          "label": "Relative bin identifiers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -295,
            "prefix": "--rel-ids"
          },
          "doc": "Purpose: Add an interval index which restarts for every chromosome.\nValue: Use 0 for zero-based or 1 for one-based relative IDs. Accepted spellings: --rel-ids, -i.\nIf omitted: Omit the relative ID column.\nConditions: Only the additional ID field changes; interval coordinates stay as generated.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--rel-ids",
            "short": "-i"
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
            "position": -294,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read fragment intervals on stdout or at --out. The FASTA reader may create a .fai beside an unindexed file if writable.",
          "outputBinding": {
            "glob": [
              "*.bed",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "chromsizes"
              },
              {
                "input": "fasta"
              },
              {
                "input": "fasta_dir"
              },
              {
                "input": "enzyme"
              },
              {
                "input": "out"
              },
              {
                "input": "header"
              },
              {
                "input": "rel_ids"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-chromsizes",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "chromsizes"
              }
            },
            "doc": "Provide the required native chromsizes argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "one-fasta",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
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
                      "input": "fasta_dir"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation for the native fasta argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-fasta",
            "severity": "error",
            "assert": {
              "op": "any",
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
                    "input": "fasta_dir"
                  }
                }
              ]
            },
            "doc": "Provide the required native fasta argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-enzyme",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "enzyme"
              }
            },
            "doc": "Provide the required native enzyme argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "relative-origin",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "rel_ids"
                  },
                  "value": 0
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "rel_ids"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use 0 or 1 as the origin of relative IDs.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "rel_ids"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "chromsizes"
              },
              {
                "input": "fasta"
              },
              {
                "input": "fasta_dir"
              },
              {
                "input": "enzyme"
              },
              {
                "input": "out"
              },
              {
                "input": "header"
              },
              {
                "input": "rel_ids"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/digest",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "file",
            "label": "Partition one reference FASTA",
            "doc": "Read the indexed FASTA and chromosome lengths in output order. With the synthetic no-site sequence the BED contains one interval per chromosome.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "chromsizes"
              },
              {
                "input": "fasta"
              },
              {
                "input": "enzyme"
              },
              {
                "input": "out"
              },
              {
                "input": "fasta_dir"
              },
              {
                "input": "header"
              },
              {
                "input": "rel_ids"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "chromsizes"
              },
              {
                "input": "fasta"
              },
              {
                "input": "enzyme"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the indexed FASTA and chromosome lengths in output order. With the synthetic no-site sequence the BED contains one interval per chromosome.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "chromsizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "chrom.sizes"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "enzyme"
                    },
                    "value": "DpnII"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "frags.bed"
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
                        "input": "chromsizes"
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
                        "input": "enzyme"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/digest",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "directory",
            "label": "Partition a FASTA directory",
            "doc": "Provide the directory of uncompressed .fa or .fasta files with usable indexes. This synthetic reference writes the same two intervals to stdout.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "chromsizes"
              },
              {
                "input": "fasta_dir"
              },
              {
                "input": "enzyme"
              },
              {
                "input": "fasta"
              },
              {
                "input": "out"
              },
              {
                "input": "header"
              },
              {
                "input": "rel_ids"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "chromsizes"
              },
              {
                "input": "fasta_dir"
              },
              {
                "input": "enzyme"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the directory of uncompressed .fa or .fasta files with usable indexes. This synthetic reference writes the same two intervals to stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "chromsizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "chrom.sizes"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fasta-dir"
                    }
                  },
                  {
                    "ref": {
                      "input": "enzyme"
                    },
                    "value": "DpnII"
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
                        "input": "chromsizes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "enzyme"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/digest-dir",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Read fragment intervals on stdout or at --out. The FASTA reader may create a .fai beside an unindexed file if writable.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#dump",
      "class": "CommandLineTool",
      "label": "cooler dump",
      "doc": "The upper-triangle file yields five bin1_id/bin2_id/count rows totaling 28 on stdout.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "dump"
      ],
      "inputs": [
        {
          "id": "cool_uri",
          "label": "Contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the matrix supplying bins, pixels and attributes.\nValue: A staged root .cool file.\nIf omitted: Use the alternative group URI. A matrix is required except for help.\nConditions: For a group in a multiresolution file use the separate native URI field.\nExample: matrix.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix or group URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an HDF5 group using its exact backend-visible location.\nValue: One path or file::/group token. A bare file addresses its root.\nIf omitted: Use the alternate staged file where available. For balancing calculations, supply the writable URI.\nConditions: Make the file available at this location before launch. No File staging or URI construction is performed for this text.\nExample: /fixtures/multi.mcool::/resolutions/4"
        },
        {
          "id": "table",
          "label": "Source table",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "chroms",
                "bins",
                "pixels"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -299,
            "prefix": "--table"
          },
          "doc": "Purpose: Select the HDF5 table to print.\nValue: chroms lists names and lengths, bins lists intervals, and pixels lists stored or requested matrix values. Accepted spellings: --table, -t.\nIf omitted: The installed 0.10.4 parser uses 'pixels'.\nConditions: Range, mirroring and balancing act on the pixel branch.\nExample: bins",
          "taffish:cli": {
            "origin": "local",
            "long": "--table",
            "short": "-t"
          }
        },
        {
          "id": "columns",
          "label": "Table columns",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -298,
            "prefix": "--columns",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose named columns from the chromosome or bin table.\nValue: Comma-separated native field names in output order. Accepted spellings: --columns, -c.\nIf omitted: Print all columns of the chosen chromosome or bin table.\nConditions: In this version the pixel branch reads count and builds fields from join/annotate/balanced instead.\nExample: chrom,start,end",
          "taffish:cli": {
            "origin": "local",
            "long": "--columns",
            "short": "-c"
          }
        },
        {
          "id": "header",
          "label": "Header row",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -297,
            "prefix": "--header"
          },
          "doc": "Purpose: Write the output column names before the data rows.\nValue: A switch with no value. Accepted spellings: --header, -H.\nIf omitted: Leave this switch off.\nConditions: This adds a header to the tab-delimited result.\nExample: Enable --header when a downstream reader expects names.",
          "taffish:cli": {
            "origin": "local",
            "long": "--header",
            "short": "-H"
          }
        },
        {
          "id": "na_rep",
          "label": "Missing-value text",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--na-rep",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the text emitted for a missing table value.\nValue: One string in the output table.\nIf omitted: Write missing values as empty text.\nConditions: Only missing values use this representation.\nExample: NA",
          "taffish:cli": {
            "origin": "local",
            "long": "--na-rep"
          }
        },
        {
          "id": "float_format",
          "label": "Floating-point format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -295,
            "prefix": "--float-format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Control the printed precision of floating values.\nValue: A printf-style floating format suffix; the implementation prepends the percent sign.\nIf omitted: The installed 0.10.4 parser uses 'g'.\nConditions: Affects textual output, not stored HDF5 values.\nExample: .3f",
          "taffish:cli": {
            "origin": "local",
            "long": "--float-format"
          }
        },
        {
          "id": "range",
          "label": "Row region",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -294,
            "prefix": "--range",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the chromosome or genomic interval along the first matrix axis.\nValue: Chromosome name or chromosome:start-end token. Accepted spellings: --range, -r.\nIf omitted: Use the whole input matrix in dump; show requires a row region.\nConditions: Use a name in the selected matrix and a valid genomic interval.\nExample: chrA",
          "taffish:cli": {
            "origin": "local",
            "long": "--range",
            "short": "-r"
          }
        },
        {
          "id": "range2",
          "label": "Column region",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -293,
            "prefix": "--range2",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the region on the second matrix axis.\nValue: Chromosome name or chromosome:start-end token. Accepted spellings: --range2, -r2.\nIf omitted: Use the row region for the column axis when a row region is set.\nConditions: In dump the first range must be set for this option to take effect.\nExample: chrB",
          "taffish:cli": {
            "origin": "local",
            "long": "--range2",
            "short": "-r2"
          }
        },
        {
          "id": "fill_lower",
          "label": "Mirror stored pixels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -292,
            "prefix": "--fill-lower"
          },
          "doc": "Purpose: Include reflected off-diagonal pixels when resolving symmetric-upper storage.\nValue: A switch with no value. Accepted spellings: --fill-lower, -f.\nIf omitted: Leave this switch off.\nConditions: Square storage keeps both triangles as supplied. The filled count sum can exceed the stored sum.\nExample: Enable --fill-lower to display the lower half of a symmetric matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fill-lower",
            "short": "-f"
          }
        },
        {
          "id": "balanced",
          "label": "Use balancing weights",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -291,
            "prefix": "--balanced"
          },
          "doc": "Purpose: Add weight-adjusted values to the pixel table.\nValue: A switch with no value. Accepted spellings: --balanced, -b.\nIf omitted: Leave this switch off.\nConditions: Requires bins/weight. The explicit --no-balance switch, when enabled in this form, cancels weight application. Inspect convergence separately.\nExample: Enable --balanced for a weighted matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--balanced",
            "short": "-b"
          }
        },
        {
          "id": "no_balance",
          "label": "Explicit raw counts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -1,
            "prefix": "--no-balance"
          },
          "doc": "Purpose: Suppress weight multiplication when exporting pixels.\nValue: A switch with no value.\nIf omitted: Follow the positive switch if enabled, otherwise output raw counts.\nConditions: With both switches the native CLI follows the last one. This form emits --no-balance last. With neither switch it also prints raw counts.\nExample: Enable --no-balance to export raw counts from a weighted matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-balance"
          }
        },
        {
          "id": "join",
          "label": "Join bin intervals",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -290,
            "prefix": "--join"
          },
          "doc": "Purpose: Replace the numeric endpoints in pixel output with two genomic intervals.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: Only the pixels table uses this transformation.\nExample: Enable --join to obtain chrom1/start1/end1 and chrom2/start2/end2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--join"
          }
        },
        {
          "id": "annotate",
          "label": "Append bin annotations",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -289,
            "prefix": "--annotate",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Attach named bins columns to each endpoint of a pixel.\nValue: Comma-separated names from the selected collection's bins table.\nIf omitted: Do not attach extra bins columns.\nConditions: Appended columns carry endpoint suffixes; missing columns cause a diagnostic.\nExample: end",
          "taffish:cli": {
            "origin": "local",
            "long": "--annotate"
          }
        },
        {
          "id": "one_based_ids",
          "label": "One-based pixel IDs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -288,
            "prefix": "--one-based-ids"
          },
          "doc": "Purpose: Add one to surviving pixel bin identifier columns during annotation.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: The annotator runs only with --annotate, --balanced or --join; join replaces the IDs. The plain pixel table is unchanged.\nExample: Enable --one-based-ids together with --annotate end.",
          "taffish:cli": {
            "origin": "local",
            "long": "--one-based-ids"
          }
        },
        {
          "id": "one_based_starts",
          "label": "One-based joined starts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -287,
            "prefix": "--one-based-starts"
          },
          "doc": "Purpose: Add one to start1 and start2 when writing annotated pixels.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: Use --join to produce these columns. A bins-table export preserves its original zero-based start.\nExample: Enable --one-based-starts with --join.",
          "taffish:cli": {
            "origin": "local",
            "long": "--one-based-starts"
          }
        },
        {
          "id": "chunksize",
          "label": "Chunk size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -286,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Control how many records are processed together.\nValue: Integer count of rows, pixels or contacts for this command; not a size in bytes. Accepted spellings: --chunksize, -k.\nIf omitted: The installed 0.10.4 parser uses 1000000.\nConditions: Large chunks increase memory demand. Use a positive count for data processing.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize",
            "short": "-k"
          }
        },
        {
          "id": "out",
          "label": "Output location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -285,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the file in which the command writes its result.\nValue: One writable path, relative to the work directory or visible to the backend. Accepted spellings: --out, -o.\nIf omitted: Write the normal result to stdout.\nConditions: A .gz suffix compresses the table. A literal dash selects stdout.\nExample: pixels.tsv.gz",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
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
            "position": -284,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read the selected table from stdout or --out. A .gz filename produces compressed text.",
          "outputBinding": {
            "glob": [
              "*.bg2",
              "*.tsv",
              "*.gz",
              "*.txt"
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "cool_uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "table"
              },
              {
                "input": "columns"
              },
              {
                "input": "header"
              },
              {
                "input": "na_rep"
              },
              {
                "input": "float_format"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "fill_lower"
              },
              {
                "input": "balanced"
              },
              {
                "input": "no_balance"
              },
              {
                "input": "join"
              },
              {
                "input": "annotate"
              },
              {
                "input": "one_based_ids"
              },
              {
                "input": "one_based_starts"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-uri",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_uri"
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
            "doc": "Choose one representation for the native cool_uri argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-cool-uri",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_uri"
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
            "doc": "Provide the required native cool_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "cool_uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "table"
              },
              {
                "input": "columns"
              },
              {
                "input": "header"
              },
              {
                "input": "na_rep"
              },
              {
                "input": "float_format"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "fill_lower"
              },
              {
                "input": "balanced"
              },
              {
                "input": "no_balance"
              },
              {
                "input": "join"
              },
              {
                "input": "annotate"
              },
              {
                "input": "one_based_ids"
              },
              {
                "input": "one_based_starts"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "out"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/dump",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "stored",
            "label": "Export stored pixels",
            "doc": "The upper-triangle file yields five bin1_id/bin2_id/count rows totaling 28 on stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "table"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "columns"
              },
              {
                "input": "header"
              },
              {
                "input": "na_rep"
              },
              {
                "input": "float_format"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "fill_lower"
              },
              {
                "input": "balanced"
              },
              {
                "input": "no_balance"
              },
              {
                "input": "join"
              },
              {
                "input": "annotate"
              },
              {
                "input": "one_based_ids"
              },
              {
                "input": "one_based_starts"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The upper-triangle file yields five bin1_id/bin2_id/count rows totaling 28 on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "pixels"
                  }
                ]
              },
              {
                "key": "explicit-raw",
                "doc": "Export the original counts from a weighted matrix. This form writes --no-balance after the positive switch, so no weighted column is printed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "weights.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "balanced"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_balance"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stored",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "table"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "table"
                          },
                          "value": "pixels"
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
                              "input": "fill_lower"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fill_lower"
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
                              "input": "join"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "join"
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
                          "op": "not",
                          "arg": {
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "balanced"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "balanced"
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
                                "input": "no_balance"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "no_balance"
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
                        "op": "defined",
                        "ref": {
                          "input": "annotate"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/dump-pixels",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/switch-01/result.json"
            ]
          },
          {
            "key": "logical",
            "label": "Expand a symmetric matrix",
            "doc": "Mirroring stored off-diagonal pixels yields eight logical rows totaling 47. Read the unexpanded table for the physical count sum.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "fill_lower"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "table"
              },
              {
                "input": "columns"
              },
              {
                "input": "header"
              },
              {
                "input": "na_rep"
              },
              {
                "input": "float_format"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "balanced"
              },
              {
                "input": "no_balance"
              },
              {
                "input": "join"
              },
              {
                "input": "annotate"
              },
              {
                "input": "one_based_ids"
              },
              {
                "input": "one_based_starts"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "fill_lower"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Mirroring stored off-diagonal pixels yields eight logical rows totaling 47. Read the unexpanded table for the physical count sum.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "fill_lower"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-logical",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                            "input": "fill_lower"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fill_lower"
                          },
                          "value": true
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
                              "input": "table"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "table"
                          },
                          "value": "pixels"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/dump-fill",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "rectangle",
            "label": "Extract a directed rectangle",
            "doc": "Restrict rows to chrB and columns to chrA. Mirroring gives (4,0,5); the stored-only rectangle has no rows.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "fill_lower"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "table"
              },
              {
                "input": "columns"
              },
              {
                "input": "header"
              },
              {
                "input": "na_rep"
              },
              {
                "input": "float_format"
              },
              {
                "input": "balanced"
              },
              {
                "input": "no_balance"
              },
              {
                "input": "join"
              },
              {
                "input": "annotate"
              },
              {
                "input": "one_based_ids"
              },
              {
                "input": "one_based_starts"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "fill_lower"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Restrict rows to chrB and columns to chrA. Mirroring gives (4,0,5); the stored-only rectangle has no rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "range"
                    },
                    "value": "chrB"
                  },
                  {
                    "ref": {
                      "input": "range2"
                    },
                    "value": "chrA"
                  },
                  {
                    "ref": {
                      "input": "fill_lower"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rectangle",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                        "input": "range"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "range2"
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
                              "input": "table"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "table"
                          },
                          "value": "pixels"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/dump-region",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "bins",
            "label": "Export bin definitions",
            "doc": "Write bins.tsv.gz with a header. Even with --one-based-starts the bins table begins at zero in this release.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "table"
              },
              {
                "input": "header"
              },
              {
                "input": "one_based_starts"
              },
              {
                "input": "out"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "columns"
              },
              {
                "input": "na_rep"
              },
              {
                "input": "float_format"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "fill_lower"
              },
              {
                "input": "balanced"
              },
              {
                "input": "no_balance"
              },
              {
                "input": "join"
              },
              {
                "input": "annotate"
              },
              {
                "input": "one_based_ids"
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
                "input": "cool_uri"
              },
              {
                "input": "table"
              },
              {
                "input": "header"
              },
              {
                "input": "one_based_starts"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write bins.tsv.gz with a header. Even with --one-based-starts the bins table begins at zero in this release.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "bins"
                  },
                  {
                    "ref": {
                      "input": "header"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "one_based_starts"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "bins.tsv.gz"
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                            "input": "table"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "table"
                          },
                          "value": "bins"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/dump-bins",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "chromosomes",
            "label": "List chromosome lengths",
            "doc": "Print the name and length in bp of each chromosome in matrix order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "table"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "columns"
              },
              {
                "input": "header"
              },
              {
                "input": "na_rep"
              },
              {
                "input": "float_format"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "fill_lower"
              },
              {
                "input": "balanced"
              },
              {
                "input": "no_balance"
              },
              {
                "input": "join"
              },
              {
                "input": "annotate"
              },
              {
                "input": "one_based_ids"
              },
              {
                "input": "one_based_starts"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the name and length in bp of each chromosome in matrix order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "chroms"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-chromosomes",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                            "input": "table"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "table"
                          },
                          "value": "chroms"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/dump-chroms",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "join",
            "label": "Export interval endpoints",
            "doc": "Replace numeric endpoints with two genomic intervals. With --one-based-starts the two start columns are shifted by one.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "join"
              },
              {
                "input": "one_based_starts"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "table"
              },
              {
                "input": "columns"
              },
              {
                "input": "header"
              },
              {
                "input": "na_rep"
              },
              {
                "input": "float_format"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "fill_lower"
              },
              {
                "input": "balanced"
              },
              {
                "input": "no_balance"
              },
              {
                "input": "annotate"
              },
              {
                "input": "one_based_ids"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "join"
              },
              {
                "input": "one_based_starts"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Replace numeric endpoints with two genomic intervals. With --one-based-starts the two start columns are shifted by one.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "join"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "one_based_starts"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-join",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                            "input": "join"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "join"
                          },
                          "value": true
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
                              "input": "table"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "table"
                          },
                          "value": "pixels"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/dump-join-one",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "annotated",
            "label": "Attach bin annotations",
            "doc": "Append end1 and end2. When the annotator is active --one-based-ids shifts surviving bin IDs by one.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "annotate"
              },
              {
                "input": "one_based_ids"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "table"
              },
              {
                "input": "columns"
              },
              {
                "input": "header"
              },
              {
                "input": "na_rep"
              },
              {
                "input": "float_format"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "fill_lower"
              },
              {
                "input": "balanced"
              },
              {
                "input": "no_balance"
              },
              {
                "input": "join"
              },
              {
                "input": "one_based_starts"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "annotate"
              },
              {
                "input": "one_based_ids"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Append end1 and end2. When the annotator is active --one-based-ids shifts surviving bin IDs by one.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotate"
                    },
                    "value": "end"
                  },
                  {
                    "ref": {
                      "input": "one_based_ids"
                    },
                    "value": true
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                        "input": "annotate"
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
                              "input": "table"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "table"
                          },
                          "value": "pixels"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/dump-annotated-ids",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "weighted",
            "label": "Export weighted values",
            "doc": "Use a matrix with bins/weight. Read balanced values alongside count; inspect the weight dataset's convergence attributes separately.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "balanced"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "table"
              },
              {
                "input": "columns"
              },
              {
                "input": "header"
              },
              {
                "input": "na_rep"
              },
              {
                "input": "float_format"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "fill_lower"
              },
              {
                "input": "no_balance"
              },
              {
                "input": "join"
              },
              {
                "input": "annotate"
              },
              {
                "input": "one_based_ids"
              },
              {
                "input": "one_based_starts"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "balanced"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a matrix with bins/weight. Read balanced values alongside count; inspect the weight dataset's convergence attributes separately.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "weights.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "balanced"
                    },
                    "value": true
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                            "input": "balanced"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "balanced"
                          },
                          "value": true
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
                              "input": "table"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "table"
                          },
                          "value": "pixels"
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
                              "input": "no_balance"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "no_balance"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/dump-balanced",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Read the selected table from stdout or --out. A .gz filename produces compressed text.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#ls",
      "class": "CommandLineTool",
      "label": "cooler ls",
      "doc": "Read a whole HDF5 file. --long prints every Cooler group URI and bin size, including the two fixture resolutions.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "ls"
      ],
      "inputs": [
        {
          "id": "cool_path",
          "label": "HDF5 file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: List the collections inside one HDF5 file.\nValue: A staged .cool, .mcool or .scool file.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Pass the file, not a group URI.\nExample: multi.mcool"
        },
        {
          "id": "long",
          "label": "Show bin size",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -299,
            "prefix": "--long"
          },
          "doc": "Purpose: Report each Cooler URI together with its bin size.\nValue: A switch with no value. Accepted spellings: --long, -l.\nIf omitted: Leave this switch off.\nConditions: Variable-width bins are displayed as <variable>.\nExample: Enable --long when choosing a resolution.",
          "taffish:cli": {
            "origin": "local",
            "long": "--long",
            "short": "-l"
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
            "position": -298,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "long"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "cool_path"
              }
            },
            "doc": "Provide the required native cool_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "long"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/ls",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "groups",
            "label": "List available matrices",
            "doc": "Read a whole HDF5 file. --long prints every Cooler group URI and bin size, including the two fixture resolutions.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_path"
              },
              {
                "input": "long"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_path"
              },
              {
                "input": "long"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a whole HDF5 file. --long prints every Cooler group URI and bin size, including the two fixture resolutions.",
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
                      "location": "multi.mcool"
                    }
                  },
                  {
                    "ref": {
                      "input": "long"
                    },
                    "value": true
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
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/ls",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#cp",
      "class": "CommandLineTool",
      "label": "cooler cp",
      "doc": "Use a staged read-only root matrix. Copy into /first in a fresh destination file; inspect the new group.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "cp"
      ],
      "inputs": [
        {
          "id": "source_file",
          "label": "Root Cooler source",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the source at the root of a staged Cooler file.\nValue: A staged .cool file.\nIf omitted: Use the alternative backend-visible source URI.\nConditions: Choose the alternative source URI for a nested HDF5 group.\nExample: matrix.cool"
        },
        {
          "id": "src_uri",
          "label": "Source group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the Cooler object to copy, link or move.\nValue: A backend-visible file or file::/group path.\nIf omitted: Provide the source for this transfer, using a staged file where the command offers that alternative.\nConditions: Same-file mutations require a writable private copy. Keep external-link targets addressable after collection.\nExample: /work-copy/objects.cool::/first"
        },
        {
          "id": "dst_uri",
          "label": "Destination group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the file and group receiving the object or link.\nValue: One writable path or path::/group argument.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Use a fresh group. --overwrite may truncate a complete destination file.\nExample: objects.cool::/new"
        },
        {
          "id": "overwrite",
          "label": "Truncate destination",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -298,
            "prefix": "--overwrite"
          },
          "doc": "Purpose: Open the destination file in truncate mode before writing.\nValue: A switch with no value. Accepted spellings: --overwrite, -w.\nIf omitted: Leave this switch off.\nConditions: A different destination file can lose every group. Same-file truncation can fail while the source is open.\nExample: Use --overwrite only for a disposable destination file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overwrite",
            "short": "-w"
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
            "position": -297,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Inspect the destination HDF5 group. Overwrite on a different file truncates that whole file.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "source_file"
              },
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-src-uri",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "source_file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "src_uri"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation for the native src_uri argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-src-uri",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "source_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "src_uri"
                  }
                }
              ]
            },
            "doc": "Provide the required native src_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-dst-uri",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "dst_uri"
              }
            },
            "doc": "Provide the required native dst_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "source_file"
              },
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "overwrite"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/cp",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "copy",
            "label": "Copy a collection",
            "doc": "Use a staged read-only root matrix. Copy into /first in a fresh destination file; inspect the new group.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "source_file"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "src_uri"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "source_file"
              },
              {
                "input": "dst_uri"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a staged read-only root matrix. Copy into /first in a fresh destination file; inspect the new group.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "dst_uri"
                    },
                    "value": "objects.cool::/first"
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
                        "input": "source_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dst_uri"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/cp",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "replace",
            "label": "Replace a whole destination file",
            "doc": "Use an explicitly disposable destination. --overwrite truncates this file before writing /new, including any previous sibling groups.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "source_file"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "src_uri"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "source_file"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "overwrite"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an explicitly disposable destination. --overwrite truncates this file before writing /new, including any previous sibling groups.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "dst_uri"
                    },
                    "value": "/work-copy/replace.cool::/new"
                  },
                  {
                    "ref": {
                      "input": "overwrite"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-replace",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "source_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dst_uri"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "overwrite"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "overwrite"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/cp-truncate",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Inspect the destination HDF5 group. Overwrite on a different file truncates that whole file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#ln",
      "class": "CommandLineTool",
      "label": "cooler ln",
      "doc": "Prepare a writable file with /first present. Add /hard in the same file; both names reference the same HDF5 object.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "ln"
      ],
      "inputs": [
        {
          "id": "src_uri",
          "label": "Source group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the Cooler object to copy, link or move.\nValue: A backend-visible file or file::/group path.\nIf omitted: Provide the source for this transfer, using a staged file where the command offers that alternative.\nConditions: Same-file mutations require a writable private copy. Keep external-link targets addressable after collection.\nExample: /work-copy/objects.cool::/first"
        },
        {
          "id": "dst_uri",
          "label": "Destination group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the file and group receiving the object or link.\nValue: One writable path or path::/group argument.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Use a fresh group. --overwrite may truncate a complete destination file.\nExample: objects.cool::/new"
        },
        {
          "id": "overwrite",
          "label": "Truncate destination",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -298,
            "prefix": "--overwrite"
          },
          "doc": "Purpose: Open the destination file in truncate mode before writing.\nValue: A switch with no value. Accepted spellings: --overwrite, -w.\nIf omitted: Leave this switch off.\nConditions: A different destination file can lose every group. Same-file truncation can fail while the source is open.\nExample: Use --overwrite only for a disposable destination file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overwrite",
            "short": "-w"
          }
        },
        {
          "id": "soft",
          "label": "Symbolic link",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -297,
            "prefix": "--soft"
          },
          "doc": "Purpose: Create a soft link in one file or an external HDF5 link across two files.\nValue: A switch with no value. Accepted spellings: --soft, -s.\nIf omitted: Leave this switch off.\nConditions: An external link continues to depend on the source path.\nExample: Enable --soft for a durable externally located source.",
          "taffish:cli": {
            "origin": "local",
            "long": "--soft",
            "short": "-s"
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
            "position": -296,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Inspect the hard, soft or external link in the writable destination. A path-based link depends on its target.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "soft"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-src-uri",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "src_uri"
              }
            },
            "doc": "Provide the required native src_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-dst-uri",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "dst_uri"
              }
            },
            "doc": "Provide the required native dst_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "soft"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/ln",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "hard",
            "label": "Hard-link a group",
            "doc": "Prepare a writable file with /first present. Add /hard in the same file; both names reference the same HDF5 object.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "soft"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a writable file with /first present. Add /hard in the same file; both names reference the same HDF5 object.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "src_uri"
                    },
                    "value": "/work-copy/objects.cool::/first"
                  },
                  {
                    "ref": {
                      "input": "dst_uri"
                    },
                    "value": "/work-copy/objects.cool::/hard"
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
                      "op": "defined",
                      "ref": {
                        "input": "src_uri"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dst_uri"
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
                              "input": "soft"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "soft"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/ln-hard",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "soft",
            "label": "Soft-link within a file",
            "doc": "Use a fresh destination group in a writable file. /soft stores a path that can break when the target is renamed.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "soft"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "soft"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a fresh destination group in a writable file. /soft stores a path that can break when the target is renamed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "src_uri"
                    },
                    "value": "/work-copy/objects.cool::/first"
                  },
                  {
                    "ref": {
                      "input": "dst_uri"
                    },
                    "value": "/work-copy/objects.cool::/soft"
                  },
                  {
                    "ref": {
                      "input": "soft"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-soft",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "src_uri"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dst_uri"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "soft"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "soft"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/ln-soft",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "external",
            "label": "Link across files",
            "doc": "Use --soft with a separate destination to create an external link. Reading external.cool later requires the source file at its recorded path.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "soft"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "soft"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --soft with a separate destination to create an external link. Reading external.cool later requires the source file at its recorded path.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "src_uri"
                    },
                    "value": "/work-copy/objects.cool::/first"
                  },
                  {
                    "ref": {
                      "input": "dst_uri"
                    },
                    "value": "external.cool::/remote"
                  },
                  {
                    "ref": {
                      "input": "soft"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-external",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "src_uri"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dst_uri"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "soft"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "soft"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/ln-external",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Inspect the hard, soft or external link in the writable destination. A path-based link depends on its target.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#mv",
      "class": "CommandLineTool",
      "label": "cooler mv",
      "doc": "Provide a private file where /hard exists and /moved is free. The object retains its contents; the old group name disappears.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "mv"
      ],
      "inputs": [
        {
          "id": "src_uri",
          "label": "Source group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the Cooler object to copy, link or move.\nValue: A backend-visible file or file::/group path.\nIf omitted: Provide the source for this transfer, using a staged file where the command offers that alternative.\nConditions: Same-file mutations require a writable private copy. Keep external-link targets addressable after collection.\nExample: /work-copy/objects.cool::/first"
        },
        {
          "id": "dst_uri",
          "label": "Destination group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the file and group receiving the object or link.\nValue: One writable path or path::/group argument.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Use a fresh group. --overwrite may truncate a complete destination file.\nExample: objects.cool::/new"
        },
        {
          "id": "overwrite",
          "label": "Truncate destination",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -298,
            "prefix": "--overwrite"
          },
          "doc": "Purpose: Open the destination file in truncate mode before writing.\nValue: A switch with no value. Accepted spellings: --overwrite, -w.\nIf omitted: Leave this switch off.\nConditions: A different destination file can lose every group. Same-file truncation can fail while the source is open.\nExample: Use --overwrite only for a disposable destination file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overwrite",
            "short": "-w"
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
            "position": -297,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Inspect both group lists. Same-file moves unlink the old group; across files this release copies and retains the source.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-src-uri",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "src_uri"
              }
            },
            "doc": "Provide the required native src_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-dst-uri",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "dst_uri"
              }
            },
            "doc": "Provide the required native dst_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "overwrite"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/mv",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "rename",
            "label": "Rename a group in one file",
            "doc": "Provide a private file where /hard exists and /moved is free. The object retains its contents; the old group name disappears.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a private file where /hard exists and /moved is free. The object retains its contents; the old group name disappears.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "src_uri"
                    },
                    "value": "/work-copy/objects.cool::/hard"
                  },
                  {
                    "ref": {
                      "input": "dst_uri"
                    },
                    "value": "/work-copy/objects.cool::/moved"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rename",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "src_uri"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dst_uri"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/mv",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "cross-file",
            "label": "Transfer between two files",
            "doc": "This release copies across files and leaves the original /source group present. Inspect the group lists in both files.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "src_uri"
              },
              {
                "input": "dst_uri"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "This release copies across files and leaves the original /source group present. Inspect the group lists in both files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "src_uri"
                    },
                    "value": "/work-copy/move-src.cool::/source"
                  },
                  {
                    "ref": {
                      "input": "dst_uri"
                    },
                    "value": "move-dst.cool::/target"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cross-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "src_uri"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dst_uri"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/mv-across-groups",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Inspect both group lists. Same-file moves unlink the old group; across files this release copies and retains the source.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#tree",
      "class": "CommandLineTool",
      "label": "cooler tree",
      "doc": "Start at /resolutions/2 in a caller-visible file and print the datasets to depth one. Bins and pixels have separate groups.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "tree"
      ],
      "inputs": [
        {
          "id": "uri",
          "label": "HDF5 hierarchy",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the HDF5 hierarchy to inspect.\nValue: A staged HDF5 file; traversal starts at its root.\nIf omitted: Supply the alternative group URI to inspect a hierarchy.\nConditions: Use the alternative group URI to start below the file root.\nExample: multi.mcool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix or group URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an HDF5 group using its exact backend-visible location.\nValue: One path or file::/group token. A bare file addresses its root.\nIf omitted: Use the alternate staged file where available. For balancing calculations, supply the writable URI.\nConditions: Make the file available at this location before launch. No File staging or URI construction is performed for this text.\nExample: /fixtures/multi.mcool::/resolutions/4"
        },
        {
          "id": "level",
          "label": "Hierarchy depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -299,
            "prefix": "--level"
          },
          "doc": "Purpose: Limit how far into the HDF5 hierarchy the display descends.\nValue: Integer depth from the selected group. Accepted spellings: -L, --level.\nIf omitted: Traverse the available hierarchy without an explicit depth limit.\nConditions: Data tree and attribute tree display different content.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--level",
            "short": "-L"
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
            "position": -298,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "level"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-uri",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "uri"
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
            "doc": "Choose one representation for the native uri argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-uri",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "uri"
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
            "doc": "Provide the required native uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "level"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/tree",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "datasets",
            "label": "Inspect dataset structure",
            "doc": "Start at /resolutions/2 in a caller-visible file and print the datasets to depth one. Bins and pixels have separate groups.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix_location"
              },
              {
                "input": "level"
              },
              {
                "input": "uri"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "matrix_location"
              },
              {
                "input": "level"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start at /resolutions/2 in a caller-visible file and print the datasets to depth one. Bins and pixels have separate groups.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix_location"
                    },
                    "value": "/fixtures/multi.mcool::/resolutions/2"
                  },
                  {
                    "ref": {
                      "input": "level"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-datasets",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix_location"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/tree",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#attrs",
      "class": "CommandLineTool",
      "label": "cooler attrs",
      "doc": "Start at /resolutions/2 in the caller-visible file. Print the HDF5 attributes to depth one, including bin-size.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "attrs"
      ],
      "inputs": [
        {
          "id": "uri",
          "label": "HDF5 hierarchy",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the HDF5 hierarchy to inspect.\nValue: A staged HDF5 file; traversal starts at its root.\nIf omitted: Supply the alternative group URI to inspect a hierarchy.\nConditions: Use the alternative group URI to start below the file root.\nExample: multi.mcool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix or group URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an HDF5 group using its exact backend-visible location.\nValue: One path or file::/group token. A bare file addresses its root.\nIf omitted: Use the alternate staged file where available. For balancing calculations, supply the writable URI.\nConditions: Make the file available at this location before launch. No File staging or URI construction is performed for this text.\nExample: /fixtures/multi.mcool::/resolutions/4"
        },
        {
          "id": "level",
          "label": "Hierarchy depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -299,
            "prefix": "--level"
          },
          "doc": "Purpose: Limit how far into the HDF5 hierarchy the display descends.\nValue: Integer depth from the selected group. Accepted spellings: -L, --level.\nIf omitted: Traverse the available hierarchy without an explicit depth limit.\nConditions: Data tree and attribute tree display different content.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--level",
            "short": "-L"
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
            "position": -298,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "level"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-uri",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "uri"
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
            "doc": "Choose one representation for the native uri argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-uri",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "uri"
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
            "doc": "Provide the required native uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "level"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/attrs",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "attributes",
            "label": "Inspect HDF5 attributes",
            "doc": "Start at /resolutions/2 in the caller-visible file. Print the HDF5 attributes to depth one, including bin-size.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix_location"
              },
              {
                "input": "level"
              },
              {
                "input": "uri"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "matrix_location"
              },
              {
                "input": "level"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start at /resolutions/2 in the caller-visible file. Print the HDF5 attributes to depth one, including bin-size.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix_location"
                    },
                    "value": "/fixtures/multi.mcool::/resolutions/2"
                  },
                  {
                    "ref": {
                      "input": "level"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-attributes",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix_location"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/attrs",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#info",
      "class": "CommandLineTool",
      "label": "cooler info",
      "doc": "The JSON on stdout includes nbins, nnz, sum and storage-mode. The sample has six bins and five stored pixels. By default the user metadata object is omitted.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "info"
      ],
      "inputs": [
        {
          "id": "cool_uri",
          "label": "Contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the matrix supplying bins, pixels and attributes.\nValue: A staged root .cool file.\nIf omitted: Use the alternative group URI. A matrix is required except for help.\nConditions: For a group in a multiresolution file use the separate native URI field.\nExample: matrix.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix or group URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an HDF5 group using its exact backend-visible location.\nValue: One path or file::/group token. A bare file addresses its root.\nIf omitted: Use the alternate staged file where available. For balancing calculations, supply the writable URI.\nConditions: Make the file available at this location before launch. No File staging or URI construction is performed for this text.\nExample: /fixtures/multi.mcool::/resolutions/4"
        },
        {
          "id": "field",
          "label": "Attribute name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -299,
            "prefix": "--field",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Print the value of one collection attribute.\nValue: A stored attribute key. Accepted spellings: --field, -f.\nIf omitted: Print the collection attributes, excluding user metadata, unless metadata mode is requested.\nConditions: Metadata mode takes precedence. Missing keys report on stdout and exit 1.\nExample: nnz",
          "taffish:cli": {
            "origin": "local",
            "long": "--field",
            "short": "-f"
          }
        },
        {
          "id": "metadata",
          "label": "Read user metadata",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -298,
            "prefix": "--metadata"
          },
          "doc": "Purpose: Print the embedded user metadata object as JSON.\nValue: A switch with no value. Accepted spellings: --metadata, -m.\nIf omitted: Leave this switch off.\nConditions: This wins over --field. A normal full info report omits user metadata.\nExample: Enable --metadata.",
          "taffish:cli": {
            "origin": "local",
            "long": "--metadata",
            "short": "-m"
          }
        },
        {
          "id": "out",
          "label": "Output location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -297,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the file in which the command writes its result.\nValue: One writable path, relative to the work directory or visible to the backend. Accepted spellings: --out, -o.\nIf omitted: Write the normal result to stdout.\nConditions: Use a new name when existing output must be preserved.\nExample: info.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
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
            "position": -296,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read JSON or a scalar from stdout or --out. For an unknown field the error goes to stdout and the selected file can remain empty.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*.tsv",
              "*.txt"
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "cool_uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "field"
              },
              {
                "input": "metadata"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-uri",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_uri"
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
            "doc": "Choose one representation for the native cool_uri argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-cool-uri",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_uri"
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
            "doc": "Provide the required native cool_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "cool_uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "field"
              },
              {
                "input": "metadata"
              },
              {
                "input": "out"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/info",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "attributes",
            "label": "Inspect collection attributes",
            "doc": "The JSON on stdout includes nbins, nnz, sum and storage-mode. The sample has six bins and five stored pixels. By default the user metadata object is omitted.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "field"
              },
              {
                "input": "metadata"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The JSON on stdout includes nbins, nnz, sum and storage-mode. The sample has six bins and five stored pixels. By default the user metadata object is omitted.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-attributes",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                              "input": "metadata"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "metadata"
                            },
                            "value": true
                          }
                        ]
                      }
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/info",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "field",
            "label": "Read one attribute",
            "doc": "Read nnz on stdout. Compare this to the physical pixels table before symmetric expansion.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "field"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "metadata"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "field"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read nnz on stdout. Compare this to the physical pixels table before symmetric expansion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "field"
                    },
                    "value": "nnz"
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                        "input": "field"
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
                              "input": "metadata"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "metadata"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/info-field",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "group",
            "label": "Inspect a resolution",
            "doc": "The caller exposes /fixtures/multi.mcool. Select its /resolutions/4 group and read the bin-size scalar 4 on stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix_location"
              },
              {
                "input": "field"
              },
              {
                "input": "cool_uri"
              },
              {
                "input": "metadata"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "matrix_location"
              },
              {
                "input": "field"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The caller exposes /fixtures/multi.mcool. Select its /resolutions/4 group and read the bin-size scalar 4 on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix_location"
                    },
                    "value": "/fixtures/multi.mcool::/resolutions/4"
                  },
                  {
                    "ref": {
                      "input": "field"
                    },
                    "value": "bin-size"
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
                        "input": "matrix_location"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "field"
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
                              "input": "metadata"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "metadata"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/group-info",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "metadata",
            "label": "Export user metadata",
            "doc": "Write the user JSON object to metadata-out.json. Metadata mode takes precedence over a simultaneous field request.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "metadata"
              },
              {
                "input": "field"
              },
              {
                "input": "out"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "metadata"
              },
              {
                "input": "field"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the user JSON object to metadata-out.json. Metadata mode takes precedence over a simultaneous field request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "field"
                    },
                    "value": "nnz"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "metadata-out.json"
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                            "input": "metadata"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "metadata"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/info-metadata",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Read JSON or a scalar from stdout or --out. For an unknown field the error goes to stdout and the selected file can remain empty.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#load",
      "class": "CommandLineTool",
      "label": "cooler load",
      "doc": "Read bin1, bin2 and count from zero-based triplets against BED intervals. The sample embeds metadata and writes 5 stored pixels totaling 28 to matrix.cool.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "load"
      ],
      "inputs": [
        {
          "id": "bins",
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
          "doc": "Purpose: Define how genomic positions map to matrix rows and columns.\nValue: A staged BED-like table with chromosome, zero-based start and exclusive end in genome order.\nIf omitted: Supply the alternative backend-visible sizes path with a bin width.\nConditions: For fixed bins from chromosome lengths select the alternate chromsizes:width argument.\nExample: bins.bed"
        },
        {
          "id": "bins_spec",
          "label": "Chromosome sizes and width",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Generate equal-width bins while reading contacts or pixels.\nValue: One backend-visible two-column chromosome-sizes path, a colon and a positive width in base pairs.\nIf omitted: Supply the alternative staged BED bin table.\nConditions: The sizes file must be accessible at the literal path. The final bin may be shorter.\nExample: /fixtures/chrom.sizes:2"
        },
        {
          "id": "pixels_path",
          "label": "Pre-binned pixels",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the sparse matrix values to store.\nValue: A staged tab-separated COO or BG2 text file; gzip is accepted.\nIf omitted: Select the dash for a finite stdin stream instead, or provide this file.\nConditions: Match --format to the columns. For an external input stream select the dash argument instead.\nExample: pixels.coo"
        },
        {
          "id": "stream",
          "label": "Read records from stdin",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-"
          },
          "doc": "Purpose: Pass a literal dash in the data-file position.\nValue: A switch emitting the positional token -.\nIf omitted: Supply a named data file; omission does not connect stdin.\nConditions: Provide a finite stream in the format required by the selected command. The form does not open a pipe.\nExample: Enable the dash and provide the rows from pixels.coo."
        },
        {
          "id": "cool_path",
          "label": "Output matrix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the new Cooler collection to this location.\nValue: One writable .cool path or path::/group, relative to the working directory or visible on the backend.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Default creation can truncate an existing file. Use a fresh destination unless you intend replacement.\nExample: result.cool"
        },
        {
          "id": "format",
          "label": "Pre-binned text format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "coo",
                "bg2"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -297,
            "prefix": "--format"
          },
          "doc": "Purpose: Choose the parser for the input rows.\nValue: coo takes bin1_id, bin2_id and count. bg2 takes two chromosome/start/end triples and a count. Accepted spellings: --format, -f.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Input is tab-delimited. COO IDs start at zero unless --one-based is used.\nExample: coo",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "metadata",
          "label": "User metadata",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -296,
            "prefix": "--metadata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Embed the contents of a JSON file as the collection's user metadata.\nValue: A staged JSON document readable in the execution environment.\nIf omitted: No user metadata file is supplied.\nConditions: Use info --metadata to read this object later.\nExample: metadata.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--metadata"
          }
        },
        {
          "id": "assembly",
          "label": "Assembly label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -295,
            "prefix": "--assembly",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Store the assembly identifier with the matrix.\nValue: An identifying text label; it does not load a reference.\nIf omitted: No explicit assembly name is supplied.\nConditions: Use a label consistent with the chromosome coordinates supplied.\nExample: example",
          "taffish:cli": {
            "origin": "local",
            "long": "--assembly"
          }
        },
        {
          "id": "field",
          "label": "Quantitative field",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -294,
            "prefix": "--field",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the numeric pixel field to ingest or aggregate.\nValue: One name=column[:dtype=type] specification using one-based input columns.\nIf omitted: Use the count column at the format's default input position.\nConditions: One occurrence is bound here. For several fields repeat the native flag separately.\nExample: count=3:dtype=float",
          "taffish:cli": {
            "origin": "local",
            "long": "--field"
          }
        },
        {
          "id": "count_as_float",
          "label": "Floating counts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -293,
            "prefix": "--count-as-float"
          },
          "doc": "Purpose: Store count as a floating-point column.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: Use for non-integral input counts. --field can also select a count dtype.\nExample: Enable --count-as-float when loading fractional counts.",
          "taffish:cli": {
            "origin": "local",
            "long": "--count-as-float"
          }
        },
        {
          "id": "one_based",
          "label": "One-based input coordinates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -292,
            "prefix": "--one-based"
          },
          "doc": "Purpose: Subtract one from COO bin IDs or from both BG2 start anchors before bin lookup.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: The BG2 parser uses start1 and start2 as anchors. A start on a bin boundary can change the assigned pixel.\nExample: Enable --one-based for one-based starts or COO IDs. On edge.bg2 the resulting pixel moves from (1,5) to (0,4).",
          "taffish:cli": {
            "origin": "local",
            "long": "--one-based"
          }
        },
        {
          "id": "comment_char",
          "label": "Comment prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -291,
            "prefix": "--comment-char",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the character marking input header or comment lines.\nValue: A single character used at the start of a line.\nIf omitted: The installed 0.10.4 parser uses '#'.\nConditions: Use a prefix that cannot begin an ordinary data row.\nExample: #",
          "taffish:cli": {
            "origin": "local",
            "long": "--comment-char"
          }
        },
        {
          "id": "no_symmetric_upper",
          "label": "Square storage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -290,
            "prefix": "--no-symmetric-upper"
          },
          "doc": "Purpose: Store the two triangles as independently supplied data.\nValue: A switch with no value. Accepted spellings: --no-symmetric-upper, -N.\nIf omitted: Leave this switch off.\nConditions: Use when a lower-triangle value is independent of its upper counterpart. Compare storage-mode and the raw pixels.\nExample: Enable --no-symmetric-upper for the two rows in square.coo.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-symmetric-upper",
            "short": "-N"
          }
        },
        {
          "id": "input_copy_status",
          "label": "Copy status of input rows",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "unique",
                "duplex"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -289,
            "prefix": "--input-copy-status"
          },
          "doc": "Purpose: Decide how lower-triangle input is handled in symmetric-upper storage.\nValue: unique represents one observation per contact and reflects reversed pairs. duplex represents mirrored input and drops lower entries.\nIf omitted: The installed 0.10.4 parser uses 'unique'.\nConditions: For independently valued upper and lower triangles select square storage.\nExample: unique",
          "taffish:cli": {
            "origin": "local",
            "long": "--input-copy-status"
          }
        },
        {
          "id": "chunksize",
          "label": "Chunk size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -288,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Control how many records are processed together.\nValue: Integer count of rows, pixels or contacts for this command; not a size in bytes. Accepted spellings: --chunksize, -c.\nIf omitted: The installed 0.10.4 parser uses 20000000.\nConditions: Large chunks increase memory demand. Use a positive count for data processing.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize",
            "short": "-c"
          }
        },
        {
          "id": "mergebuf",
          "label": "Merge buffer",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -287,
            "prefix": "--mergebuf"
          },
          "doc": "Purpose: Limit the number of pixel records buffered in a merge epoch.\nValue: Integer number of pixel records.\nIf omitted: Use the input chunk size as the number of buffered pixel records.\nConditions: This applies when temporary partial coolers are merged.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "long": "--mergebuf"
          }
        },
        {
          "id": "temp_dir",
          "label": "Temporary directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": -286,
            "prefix": "--temp-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where partial matrices are written during ingestion.\nValue: A backend-visible writable directory path; a literal dash asks for the platform temp directory.\nIf omitted: Use the native ingest routine's temporary location near the output; a dash requests the platform temporary directory.\nConditions: Allow enough space for temporary partial matrices.\nExample: -",
          "taffish:cli": {
            "origin": "local",
            "long": "--temp-dir"
          }
        },
        {
          "id": "max_merge",
          "label": "Merge fan-in",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -285,
            "prefix": "--max-merge"
          },
          "doc": "Purpose: Limit how many intermediate chunks are combined in a single pass.\nValue: An integer number of chunks.\nIf omitted: The installed 0.10.4 parser uses 200.\nConditions: This controls external merging of unordered input.\nExample: 20",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-merge"
          }
        },
        {
          "id": "no_delete_temp",
          "label": "Keep temporary files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -284,
            "prefix": "--no-delete-temp"
          },
          "doc": "Purpose: Retain temporary partial matrices after the operation.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: Inspect the chosen temporary location. This can leave files outside the result directory.\nExample: Enable --no-delete-temp when inspecting the intermediate chunks.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-delete-temp"
          }
        },
        {
          "id": "storage_options",
          "label": "HDF5 storage options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -283,
            "prefix": "--storage-options",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass dataset filter settings to HDF5.\nValue: One comma-separated key=value token. The release parses values before passing them to h5py.\nIf omitted: No explicit value is supplied for this option.\nConditions: The installed HDF5 filter must support the requested combination.\nExample: compression=gzip,compression_opts=4",
          "taffish:cli": {
            "origin": "local",
            "long": "--storage-options"
          }
        },
        {
          "id": "append",
          "label": "Append collection",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -282,
            "prefix": "--append"
          },
          "doc": "Purpose: Open the output file for additional collections.\nValue: A switch with no value. Accepted spellings: --append, -a.\nIf omitted: Leave this switch off.\nConditions: Use a distinct group URI to retain other collections; a colliding group may still be replaced.\nExample: Enable --append for another group in a writable .mcool file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--append",
            "short": "-a"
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
            "position": -281,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Inspect storage-mode, nbins, nnz and the stored pixels/count in the output collection.",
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
          "role": "data",
          "doc": "A dash at the data-file position reads a finite tab-delimited stream supplied by the caller. Use the named File for a conventional CWL file-input job."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Only one occurrence of --field is bound. Repeat the option manually to supply several values."
        ],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "bins"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "stream"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "field"
              },
              {
                "input": "count_as_float"
              },
              {
                "input": "one_based"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "append"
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
                      "input": "bins"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "bins_spec"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation for the native bins_path argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
                    "input": "bins"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bins_spec"
                  }
                }
              ]
            },
            "doc": "Provide the required native bins_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "one-pixels-path",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "pixels_path"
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
            "doc": "Choose one representation for the native pixels_path argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-pixels-path",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "pixels_path"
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
            "doc": "Provide the required native pixels_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-cool-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "cool_path"
              }
            },
            "doc": "Provide the required native cool_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-format",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "format"
              }
            },
            "doc": "Provide the required native format argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "bins"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "stream"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "field"
              },
              {
                "input": "count_as_float"
              },
              {
                "input": "one_based"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "append"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/load",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "coo",
            "label": "Load pre-binned COO triplets",
            "doc": "Read bin1, bin2 and count from zero-based triplets against BED intervals. The sample embeds metadata and writes 5 stored pixels totaling 28 to matrix.cool.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bins"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "stream"
              },
              {
                "input": "field"
              },
              {
                "input": "count_as_float"
              },
              {
                "input": "one_based"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read bin1, bin2 and count from zero-based triplets against BED intervals. The sample embeds metadata and writes 5 stored pixels totaling 28 to matrix.cool.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins"
                    },
                    "value": {
                      "class": "File",
                      "location": "bins.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "pixels_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "pixels.coo"
                    }
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": "matrix.cool"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "coo"
                  },
                  {
                    "ref": {
                      "input": "metadata"
                    },
                    "value": {
                      "class": "File",
                      "location": "metadata.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": "example"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-coo",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins_spec"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pixels_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
                      }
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
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "coo"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/load-coo",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "bg2",
            "label": "Load paired genomic intervals",
            "doc": "Each BG2 row gives two genomic intervals and a count. Make chrom.sizes visible under /fixtures before launch; width 2 defines six bins in bg.cool.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bins_spec"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "bins"
              },
              {
                "input": "stream"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "field"
              },
              {
                "input": "count_as_float"
              },
              {
                "input": "one_based"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins_spec"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Each BG2 row gives two genomic intervals and a count. Make chrom.sizes visible under /fixtures before launch; width 2 defines six bins in bg.cool.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins_spec"
                    },
                    "value": "/fixtures/chrom.sizes:2"
                  },
                  {
                    "ref": {
                      "input": "pixels_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "pixels.bg2"
                    }
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": "bg.cool"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bg2"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bg2",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bins_spec"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pixels_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
                      }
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
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "bg2"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/load-bg2",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "stdin",
            "label": "Read a pixel stream",
            "doc": "Supply COO triplets on finite stdin and a dash in the data-file position. The result is stdin.cool. The caller must provide the stream.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Provide finite input through the calling environment; this form does not synthesize a producer or CWL file redirection."
            },
            "inputs": [
              {
                "input": "bins"
              },
              {
                "input": "stream"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "field"
              },
              {
                "input": "count_as_float"
              },
              {
                "input": "one_based"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins"
              },
              {
                "input": "stream"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply COO triplets on finite stdin and a dash in the data-file position. The result is stdin.cool. The caller must provide the stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "pixels.coo"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins"
                    },
                    "value": {
                      "class": "File",
                      "location": "bins.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": "stdin.cool"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "coo"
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
                          "op": "defined",
                          "ref": {
                            "input": "bins"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins_spec"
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
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
                      }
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
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "coo"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/load-stdin",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "square",
            "label": "Keep independently valued triangles",
            "doc": "Read the two directed rows in square.coo. Inspect 3 at (0,1) and 4 at (1,0) in square.cool and its storage-mode.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bins"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "stream"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "field"
              },
              {
                "input": "count_as_float"
              },
              {
                "input": "one_based"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "no_symmetric_upper"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the two directed rows in square.coo. Inspect 3 at (0,1) and 4 at (1,0) in square.cool and its storage-mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins"
                    },
                    "value": {
                      "class": "File",
                      "location": "bins.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "pixels_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "square.coo"
                    }
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": "square.cool"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "coo"
                  },
                  {
                    "ref": {
                      "input": "no_symmetric_upper"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-square",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins_spec"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pixels_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
                      }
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
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "coo"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "no_symmetric_upper"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_symmetric_upper"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/load-square",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "bg2-origin",
            "label": "Load one-based BG2 starts",
            "doc": "For edge.bg2, the two starts lie exactly on 2 bp boundaries. With --one-based the stored (row, column, count) is (0,4,6). The same row without that flag gives (1,5,6). Read the stored pixels rather than inferring origin from the file suffix.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bins"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "one_based"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "stream"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "field"
              },
              {
                "input": "count_as_float"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "one_based"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For edge.bg2, the two starts lie exactly on 2 bp boundaries. With --one-based the stored (row, column, count) is (0,4,6). The same row without that flag gives (1,5,6). Read the stored pixels rather than inferring origin from the file suffix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins"
                    },
                    "value": {
                      "class": "File",
                      "location": "bins.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "pixels_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "edge.bg2"
                    }
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": "edge-one.cool"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bg2"
                  },
                  {
                    "ref": {
                      "input": "one_based"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bg2-origin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins_spec"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pixels_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
                      }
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
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "bg2"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "one_based"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "one_based"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/bg2-one",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "append",
            "label": "Add a matrix group to an existing file",
            "doc": "The caller provides a writable append.cool containing /previous. Load the new matrix at /new using --append, then inspect both group lists and pixels in the same file.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bins"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "append"
              },
              {
                "input": "bins_spec"
              },
              {
                "input": "stream"
              },
              {
                "input": "metadata"
              },
              {
                "input": "assembly"
              },
              {
                "input": "field"
              },
              {
                "input": "count_as_float"
              },
              {
                "input": "one_based"
              },
              {
                "input": "comment_char"
              },
              {
                "input": "no_symmetric_upper"
              },
              {
                "input": "input_copy_status"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "mergebuf"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "max_merge"
              },
              {
                "input": "no_delete_temp"
              },
              {
                "input": "storage_options"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "bins"
              },
              {
                "input": "pixels_path"
              },
              {
                "input": "cool_path"
              },
              {
                "input": "format"
              },
              {
                "input": "append"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The caller provides a writable append.cool containing /previous. Load the new matrix at /new using --append, then inspect both group lists and pixels in the same file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bins"
                    },
                    "value": {
                      "class": "File",
                      "location": "bins.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "pixels_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "pixels.coo"
                    }
                  },
                  {
                    "ref": {
                      "input": "cool_path"
                    },
                    "value": "/work-copy/append.cool::/new"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "coo"
                  },
                  {
                    "ref": {
                      "input": "append"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-append",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bins_spec"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pixels_path"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cool_path"
                      }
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
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "coo"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "append"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "append"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/append",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Inspect storage-mode, nbins, nnz and the stored pixels/count in the output collection.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "One occurrence of each repeatable option is bound here: --field. Additional occurrences require a manual invocation. The named forms describe the documented tasks."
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
      "id": "#makebins",
      "class": "CommandLineTool",
      "label": "cooler makebins",
      "doc": "Use the chromosome lengths and a width in base pairs. Six BED intervals go to stdout, ending at their chromosome lengths.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "makebins"
      ],
      "inputs": [
        {
          "id": "chromsizes",
          "label": "Chromosome lengths",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set chromosome names, lengths and iteration order.\nValue: A staged two-column table, one chromosome and length in base pairs per row.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Names must match any FASTA records or contact coordinates in this task.\nExample: chrom.sizes"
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
          "doc": "Purpose: Divide each chromosome into consecutive intervals of this width.\nValue: Positive integer number of base pairs.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: The terminal interval ends at the chromosome length.\nExample: 2"
        },
        {
          "id": "out",
          "label": "Output location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -298,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the file in which the command writes its result.\nValue: One writable path, relative to the work directory or visible to the backend. Accepted spellings: --out, -o.\nIf omitted: Write the normal result to stdout.\nConditions: Use a new name when existing output must be preserved.\nExample: bins.bed",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-o"
          }
        },
        {
          "id": "header",
          "label": "Header row",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -297,
            "prefix": "--header"
          },
          "doc": "Purpose: Write the output column names before the data rows.\nValue: A switch with no value. Accepted spellings: --header, -H.\nIf omitted: Leave this switch off.\nConditions: This adds a header to the tab-delimited result.\nExample: Enable --header when a downstream reader expects names.",
          "taffish:cli": {
            "origin": "local",
            "long": "--header",
            "short": "-H"
          }
        },
        {
          "id": "rel_ids",
          "label": "Relative bin identifiers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--rel-ids"
          },
          "doc": "Purpose: Add an interval index which restarts for every chromosome.\nValue: Use 0 for zero-based or 1 for one-based relative IDs. Accepted spellings: --rel-ids, -i.\nIf omitted: Omit the relative ID column.\nConditions: Only the additional ID field changes; interval coordinates stay as generated.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--rel-ids",
            "short": "-i"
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
            "position": -295,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read the BED table on stdout or at --out. Relative IDs reset at each chromosome.",
          "outputBinding": {
            "glob": [
              "*.bed",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "chromsizes"
              },
              {
                "input": "binsize"
              },
              {
                "input": "out"
              },
              {
                "input": "header"
              },
              {
                "input": "rel_ids"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-chromsizes",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "chromsizes"
              }
            },
            "doc": "Provide the required native chromsizes argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "doc": "Provide the required native binsize argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "positive-width",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "binsize"
              },
              "value": 0
            },
            "doc": "A fixed bin width must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
          },
          {
            "key": "relative-origin",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "rel_ids"
                  },
                  "value": 0
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "rel_ids"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use 0 or 1 as the origin of relative IDs.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "rel_ids"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "chromsizes"
              },
              {
                "input": "binsize"
              },
              {
                "input": "out"
              },
              {
                "input": "header"
              },
              {
                "input": "rel_ids"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/makebins",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "bins",
            "label": "Generate fixed-width bins",
            "doc": "Use the chromosome lengths and a width in base pairs. Six BED intervals go to stdout, ending at their chromosome lengths.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "chromsizes"
              },
              {
                "input": "binsize"
              },
              {
                "input": "out"
              },
              {
                "input": "header"
              },
              {
                "input": "rel_ids"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "chromsizes"
              },
              {
                "input": "binsize"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the chromosome lengths and a width in base pairs. Six BED intervals go to stdout, ending at their chromosome lengths.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "chromsizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "chrom.sizes"
                    }
                  },
                  {
                    "ref": {
                      "input": "binsize"
                    },
                    "value": 2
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
                        "input": "chromsizes"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/makebins",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "relative",
            "label": "Save relative bin IDs",
            "doc": "Write ids.tsv with a header and one-based IDs restarting at each chromosome. The underlying BED starts stay zero-based.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "chromsizes"
              },
              {
                "input": "binsize"
              },
              {
                "input": "header"
              },
              {
                "input": "rel_ids"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "chromsizes"
              },
              {
                "input": "binsize"
              },
              {
                "input": "header"
              },
              {
                "input": "rel_ids"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write ids.tsv with a header and one-based IDs restarting at each chromosome. The underlying BED starts stay zero-based.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "chromsizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "chrom.sizes"
                    }
                  },
                  {
                    "ref": {
                      "input": "binsize"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "header"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rel_ids"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "ids.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-relative",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chromsizes"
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
                            "input": "rel_ids"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "rel_ids"
                          },
                          "value": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/makebins-file",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Read the BED table on stdout or at --out. Relative IDs reset at each chromosome.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#merge",
      "class": "CommandLineTool",
      "label": "cooler merge",
      "doc": "Use two root matrices with identical bins. Passing the fixture twice doubles every count in merged.cool.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "merge"
      ],
      "inputs": [
        {
          "id": "out_path",
          "label": "Merged matrix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write aggregated pixel values to a new matrix.\nValue: A writable output .cool path or file::/group URI.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Only shared chromosome definitions, base bins and selected pixel value columns transfer.\nExample: merged.cool"
        },
        {
          "id": "in_paths",
          "label": "Matrices to merge",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the matrices to aggregate on a shared bin grid.\nValue: An ordered array of staged root .cool files, one argument per item.\nIf omitted: Supply the alternative ordered list of backend-visible URIs.\nConditions: Bin segmentation must agree. Selecting the same matrix twice adds its counts twice.\nExample: Two entries pointing to matrix.cool."
        },
        {
          "id": "in_locations",
          "label": "Matrix URI list",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Merge caller-visible matrix roots or nested groups.\nValue: An ordered array of native paths or file::/group strings, one per source.\nIf omitted: Supply the staged list of root .cool files.\nConditions: Choose this list or the staged File list. All paths must resolve in the backend.\nExample: [\"/fixtures/matrix.cool\", \"/fixtures/multi.mcool::/resolutions/2\"]"
        },
        {
          "id": "chunksize",
          "label": "Chunk size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -298,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Control how many records are processed together.\nValue: Integer count of rows, pixels or contacts for this command; not a size in bytes. Accepted spellings: --chunksize, -c.\nIf omitted: The installed 0.10.4 parser uses 20000000.\nConditions: Large chunks increase memory demand. Use a positive count for data processing.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize",
            "short": "-c"
          }
        },
        {
          "id": "field",
          "label": "Quantitative field",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -297,
            "prefix": "--field",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the numeric pixel field to ingest or aggregate.\nValue: One stored value column, optionally followed by :dtype=type,agg=method.\nIf omitted: Aggregate count using the normal sum behavior.\nConditions: One occurrence is bound here. For several fields repeat the native flag separately.\nExample: count:dtype=float",
          "taffish:cli": {
            "origin": "local",
            "long": "--field"
          }
        },
        {
          "id": "append",
          "label": "Append collection",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--append"
          },
          "doc": "Purpose: Open the output file for additional collections.\nValue: A switch with no value. Accepted spellings: --append, -a.\nIf omitted: Leave this switch off.\nConditions: Use a distinct group URI to retain other collections; a colliding group may still be replaced.\nExample: Enable --append for another group in a writable .mcool file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--append",
            "short": "-a"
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
            "position": -295,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read the merged pixels, count sum and common bin grid. Additional per-bin annotations from input files do not automatically transfer.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Only one occurrence of --field is bound. Repeat the option manually to supply several values."
        ],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "out_path"
              },
              {
                "input": "in_paths"
              },
              {
                "input": "in_locations"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "field"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-out-path",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "out_path"
              }
            },
            "doc": "Provide the required native out_path argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "one-in-paths",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "in_paths"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "in_paths"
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
                          "input": "in_locations"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "in_locations"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Choose one representation for the native in_paths argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-in-paths",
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
                        "input": "in_paths"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "in_paths"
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
                        "input": "in_locations"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "in_locations"
                      },
                      "min": 1
                    }
                  ]
                }
              ]
            },
            "doc": "Provide the required native in_paths argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "out_path"
              },
              {
                "input": "in_paths"
              },
              {
                "input": "in_locations"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "field"
              },
              {
                "input": "append"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/merge",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "sum",
            "label": "Merge matrices on shared bins",
            "doc": "Use two root matrices with identical bins. Passing the fixture twice doubles every count in merged.cool.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "out_path"
              },
              {
                "input": "in_paths"
              },
              {
                "input": "in_locations"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "field"
              },
              {
                "input": "append"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "out_path"
              },
              {
                "input": "in_paths"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use two root matrices with identical bins. Passing the fixture twice doubles every count in merged.cool.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "merged.cool"
                  },
                  {
                    "ref": {
                      "input": "in_paths"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "matrix.cool"
                      },
                      {
                        "class": "File",
                        "location": "matrix.cool"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sum",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_path"
                      }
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
                                "input": "in_paths"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "in_paths"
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
                                "input": "in_locations"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "in_locations"
                              },
                              "min": 1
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/merge",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Read the merged pixels, count sum and common bin grid. Additional per-bin annotations from input files do not automatically transfer.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "One occurrence of each repeatable option is bound here: --field. Additional occurrences require a manual invocation. The named forms describe the documented tasks."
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
      "id": "#show",
      "class": "CommandLineTool",
      "label": "cooler show",
      "doc": "Plot the chrA by chrB rectangle. The packaged Agg backend writes a static plot.png at 72 dpi; live display has no verified route in this image.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "show"
      ],
      "inputs": [
        {
          "id": "cool_uri",
          "label": "Contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the matrix supplying bins, pixels and attributes.\nValue: A staged root .cool file.\nIf omitted: Use the alternative group URI. A matrix is required except for help.\nConditions: For a group in a multiresolution file use the separate native URI field.\nExample: matrix.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix or group URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an HDF5 group using its exact backend-visible location.\nValue: One path or file::/group token. A bare file addresses its root.\nIf omitted: Use the alternate staged file where available. For balancing calculations, supply the writable URI.\nConditions: Make the file available at this location before launch. No File staging or URI construction is performed for this text.\nExample: /fixtures/multi.mcool::/resolutions/4"
        },
        {
          "id": "range",
          "label": "Row region",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the chromosome or genomic interval along the first matrix axis.\nValue: Chromosome name or chromosome:start-end token.\nIf omitted: Required for this data operation; native help can be requested without it.\nConditions: Use a name in the selected matrix and a valid genomic interval.\nExample: chrA"
        },
        {
          "id": "range2",
          "label": "Column region",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -298,
            "prefix": "--range2",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the region on the second matrix axis.\nValue: Chromosome name or chromosome:start-end token. Accepted spellings: --range2, -r2.\nIf omitted: Use the row region for the column axis when a row region is set.\nConditions: In dump the first range must be set for this option to take effect.\nExample: chrB",
          "taffish:cli": {
            "origin": "local",
            "long": "--range2",
            "short": "-r2"
          }
        },
        {
          "id": "balanced",
          "label": "Use balancing weights",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -297,
            "prefix": "--balanced"
          },
          "doc": "Purpose: Calculate matrix values using the two bins' weights.\nValue: A switch with no value. Accepted spellings: --balanced, -b.\nIf omitted: Leave this switch off.\nConditions: The bins table must contain the expected weight field. A stored weight does not guarantee convergence.\nExample: Enable --balanced for a previously balanced matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--balanced",
            "short": "-b"
          }
        },
        {
          "id": "out",
          "label": "Output location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -296,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the file in which the command writes its result.\nValue: One writable path, relative to the work directory or visible to the backend. Accepted spellings: --out, -o.\nIf omitted: The native CLI requests an interactive display; this image selects the noninteractive Agg backend.\nConditions: The extension determines image format. The packaged Agg backend supports saving a static plot.\nExample: plot.png",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-o"
          }
        },
        {
          "id": "dpi",
          "label": "Raster resolution",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -295,
            "prefix": "--dpi"
          },
          "doc": "Purpose: Set display resolution when saving a plot.\nValue: Integer dots per inch.\nIf omitted: Use the active Matplotlib save resolution.\nConditions: Applies to file output; final pixel dimensions also depend on figure size.\nExample: 72",
          "taffish:cli": {
            "origin": "local",
            "long": "--dpi"
          }
        },
        {
          "id": "scale",
          "label": "Colour transformation",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "linear",
                "log2",
                "log10"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -294,
            "prefix": "--scale"
          },
          "doc": "Purpose: Transform contact values before mapping them to colours.\nValue: linear, log2 or log10. Accepted spellings: --scale, -s.\nIf omitted: The installed 0.10.4 parser uses 'log10'.\nConditions: Set colour limits in the transformed scale.\nExample: linear",
          "taffish:cli": {
            "origin": "local",
            "long": "--scale",
            "short": "-s"
          }
        },
        {
          "id": "force",
          "label": "Allow a large display",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -293,
            "prefix": "--force"
          },
          "doc": "Purpose: Bypass the native guard for a very large plot.\nValue: A switch with no value. Accepted spellings: --force, -f.\nIf omitted: Leave this switch off.\nConditions: Plotting a large dense slice may exceed available memory.\nExample: In an appropriately provisioned environment enable --force for the guarded size.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          }
        },
        {
          "id": "zmin",
          "label": "Minimum colour value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -292,
            "prefix": "--zmin"
          },
          "doc": "Purpose: Set the lower bound of the colour scale.\nValue: A number in the selected linear or logarithmic units.\nIf omitted: Determine the lower colour limit from the data.\nConditions: Use bounds consistent with the matrix and zmax.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--zmin"
          }
        },
        {
          "id": "zmax",
          "label": "Maximum colour value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -291,
            "prefix": "--zmax"
          },
          "doc": "Purpose: Set the upper bound of the colour scale.\nValue: A number in the selected linear or logarithmic units.\nIf omitted: Determine the upper colour limit from the data.\nConditions: Use bounds consistent with the matrix and zmin.\nExample: 10",
          "taffish:cli": {
            "origin": "local",
            "long": "--zmax"
          }
        },
        {
          "id": "cmap",
          "label": "Colour map",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -290,
            "prefix": "--cmap",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a Matplotlib colour map for the image.\nValue: An installed Matplotlib map name.\nIf omitted: The installed 0.10.4 parser uses 'YlOrRd'.\nConditions: The fixed image uses the noninteractive Agg backend.\nExample: viridis",
          "taffish:cli": {
            "origin": "local",
            "long": "--cmap"
          }
        },
        {
          "id": "field",
          "label": "Pixel field",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -289,
            "prefix": "--field",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the stored numerical field used in the display.\nValue: An existing pixel column name.\nIf omitted: Display the count column.\nConditions: The selected matrix must contain that column.\nExample: count",
          "taffish:cli": {
            "origin": "local",
            "long": "--field"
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
            "position": -288,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Collect the saved plot. The released Matplotlib backend is Agg. A native no-output invocation requests display but no visible interactive window has been verified.",
          "outputBinding": {
            "glob": [
              "*.png",
              "*.pdf",
              "*.jpg",
              "*.svg",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Interactive window display requires a GUI backend; the fixed image selects Agg."
        ],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "cool_uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "balanced"
              },
              {
                "input": "out"
              },
              {
                "input": "dpi"
              },
              {
                "input": "scale"
              },
              {
                "input": "force"
              },
              {
                "input": "zmin"
              },
              {
                "input": "zmax"
              },
              {
                "input": "cmap"
              },
              {
                "input": "field"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-uri",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_uri"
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
            "doc": "Choose one representation for the native cool_uri argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-cool-uri",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_uri"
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
            "doc": "Provide the required native cool_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "key": "need-range",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "range"
              }
            },
            "doc": "Provide the required native range argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "cool_uri"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "balanced"
              },
              {
                "input": "out"
              },
              {
                "input": "dpi"
              },
              {
                "input": "scale"
              },
              {
                "input": "force"
              },
              {
                "input": "zmin"
              },
              {
                "input": "zmax"
              },
              {
                "input": "cmap"
              },
              {
                "input": "field"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/show",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "plot",
            "label": "Save a contact matrix plot",
            "doc": "Plot the chrA by chrB rectangle. The packaged Agg backend writes a static plot.png at 72 dpi; live display has no verified route in this image.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "scale"
              },
              {
                "input": "out"
              },
              {
                "input": "dpi"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "balanced"
              },
              {
                "input": "force"
              },
              {
                "input": "zmin"
              },
              {
                "input": "zmax"
              },
              {
                "input": "cmap"
              },
              {
                "input": "field"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "range"
              },
              {
                "input": "range2"
              },
              {
                "input": "scale"
              },
              {
                "input": "out"
              },
              {
                "input": "dpi"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Plot the chrA by chrB rectangle. The packaged Agg backend writes a static plot.png at 72 dpi; live display has no verified route in this image.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "range"
                    },
                    "value": "chrA"
                  },
                  {
                    "ref": {
                      "input": "range2"
                    },
                    "value": "chrB"
                  },
                  {
                    "ref": {
                      "input": "scale"
                    },
                    "value": "linear"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plot.png"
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
                "key": "select-plot",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                        "input": "range"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/show",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "headless",
            "label": "Request the native display",
            "doc": "Omit --out to request display in the active Matplotlib backend. In this packaged Agg environment the command returns zero with no saved plot. A live interactive window requires a suitable display environment and has not been tested.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "range"
              },
              {
                "input": "scale"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "range2"
              },
              {
                "input": "balanced"
              },
              {
                "input": "out"
              },
              {
                "input": "dpi"
              },
              {
                "input": "force"
              },
              {
                "input": "zmin"
              },
              {
                "input": "zmax"
              },
              {
                "input": "cmap"
              },
              {
                "input": "field"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "range"
              },
              {
                "input": "scale"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Omit --out to request display in the active Matplotlib backend. In this packaged Agg environment the command returns zero with no saved plot. A live interactive window requires a suitable display environment and has not been tested.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "range"
                    },
                    "value": "chrA"
                  },
                  {
                    "ref": {
                      "input": "scale"
                    },
                    "value": "linear"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-headless",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                        "input": "range"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/headless-show",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Collect the saved plot. The released Matplotlib backend is Agg. A native no-output invocation requests display but no visible interactive window has been verified.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
      "id": "#zoomify",
      "class": "CommandLineTool",
      "label": "cooler zoomify",
      "doc": "Generate 2 bp and 4 bp matrices. Locate /resolutions/2 and /resolutions/4 in multi.mcool using ls.",
      "baseCommand": [
        "taf-cooler",
        "cooler",
        "zoomify"
      ],
      "inputs": [
        {
          "id": "cool_uri",
          "label": "Contact matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the matrix supplying bins, pixels and attributes.\nValue: A staged root .cool file.\nIf omitted: Use the alternative group URI. A matrix is required except for help.\nConditions: For a group in a multiresolution file use the separate native URI field.\nExample: matrix.cool"
        },
        {
          "id": "matrix_location",
          "label": "Matrix or group URI",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an HDF5 group using its exact backend-visible location.\nValue: One path or file::/group token. A bare file addresses its root.\nIf omitted: Use the alternate staged file where available. For balancing calculations, supply the writable URI.\nConditions: Make the file available at this location before launch. No File staging or URI construction is performed for this text.\nExample: /fixtures/multi.mcool::/resolutions/4"
        },
        {
          "id": "nproc",
          "label": "Worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -299,
            "prefix": "--nproc"
          },
          "doc": "Purpose: Choose the number of parallel workers requested for this operation.\nValue: Integer number of processes or sort workers. Accepted spellings: --nproc, -n, -p.\nIf omitted: The installed 0.10.4 parser uses 1.\nConditions: One is appropriate for the small fixture. Balancing inside zoomify has a separate worker setting.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nproc",
            "short": "-p"
          }
        },
        {
          "id": "chunksize",
          "label": "Chunk size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -298,
            "prefix": "--chunksize"
          },
          "doc": "Purpose: Control how many records are processed together.\nValue: Integer count of rows, pixels or contacts for this command; not a size in bytes. Accepted spellings: --chunksize, -c.\nIf omitted: The installed 0.10.4 parser uses 10000000.\nConditions: Large chunks increase memory demand. Use a positive count for data processing.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunksize",
            "short": "-c"
          }
        },
        {
          "id": "resolutions",
          "label": "Output resolutions",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -297,
            "prefix": "--resolutions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the bin widths included in the multiresolution file.\nValue: A comma-separated list of widths in bp, or the release B/N progression notation. Accepted spellings: --resolutions, -r.\nIf omitted: Choose the release's automatic binary progression from the base resolution.\nConditions: Resolutions must be derivable from the supplied base matrices. The legacy layout follows its own zoom progression.\nExample: 2,4",
          "taffish:cli": {
            "origin": "local",
            "long": "--resolutions",
            "short": "-r"
          }
        },
        {
          "id": "balance",
          "label": "Balance zoom levels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -296,
            "prefix": "--balance"
          },
          "doc": "Purpose: Run the Cooler's balancing operation on zoom levels after aggregation.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: Inspect weight dataset attributes and convergence logs at each level.\nExample: Enable --balance when per-level weights are required.",
          "taffish:cli": {
            "origin": "local",
            "long": "--balance"
          }
        },
        {
          "id": "balance_args",
          "label": "Zoom balancing options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -295,
            "prefix": "--balance-args",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a single additional option string to the native balancing step.\nValue: One string containing balance options; the native CLI separates its words.\nIf omitted: Use the balancing command's options and defaults when balancing is enabled.\nConditions: Only effective with --balance. Worker counts for balancing are independent of aggregation.\nExample: --nproc 1 --ignore-diags 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--balance-args"
          }
        },
        {
          "id": "base_uri",
          "label": "Additional base matrix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -294,
            "prefix": "--base-uri",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Provide another source resolution to the pyramid builder.\nValue: One backend-visible file or file::/group path. Accepted spellings: --base-uri, -i.\nIf omitted: Use only the primary base matrix.\nConditions: This form binds one additional source. Repeat the native flag to add more.\nExample: /fixtures/multi.mcool::/resolutions/4",
          "taffish:cli": {
            "origin": "local",
            "long": "--base-uri",
            "short": "-i"
          }
        },
        {
          "id": "out",
          "label": "Output location",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": -293,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the file in which the command writes its result.\nValue: One writable path, relative to the work directory or visible to the backend. Accepted spellings: --out, -o.\nIf omitted: Derive the name by substituting .mcool for .cool in the input path. Choose an explicit fresh path for other suffixes.\nConditions: Use a fresh multiresolution file. This version uses only the file part of an output URI.\nExample: multi.mcool",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-o"
          }
        },
        {
          "id": "field",
          "label": "Quantitative field",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -292,
            "prefix": "--field",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the numeric pixel field to ingest or aggregate.\nValue: One stored value column, optionally followed by :dtype=type,agg=method.\nIf omitted: Aggregate count using the normal sum behavior.\nConditions: One occurrence is bound here. For several fields repeat the native flag separately.\nExample: count:dtype=float",
          "taffish:cli": {
            "origin": "local",
            "long": "--field"
          }
        },
        {
          "id": "legacy",
          "label": "Legacy hierarchy",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -291,
            "prefix": "--legacy"
          },
          "doc": "Purpose: Write integer zoom-level groups used by legacy readers.\nValue: A switch with no value.\nIf omitted: Leave this switch off.\nConditions: Use ls to inspect the actual paths; standard multiresolution files use /resolutions/<bp>.\nExample: Enable --legacy when a consumer requires integer group names.",
          "taffish:cli": {
            "origin": "local",
            "long": "--legacy"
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
            "position": -290,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this native command's usage and options.\nValue: A switch with no value. Accepted spellings: -h, --help.\nIf omitted: Continue with normal argument parsing for this command.\nConditions: Help exits before requiring data arguments.\nExample: Enable --help.",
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "primary_files",
          "label": "Job result files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Inspect the physical HDF5 groups in the output multiresolution file using ls; legacy group names differ.",
          "outputBinding": {
            "glob": [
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
          "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Only one occurrence of --base-uri is bound. Repeat the option manually to supply several values.",
          "Only one occurrence of --field is bound. Repeat the option manually to supply several values."
        ],
        "missingOutputs": [
          "Only the listed suffixes in the job root are collected by the file port, where present. Retrieve externally written paths, modified inputs, arbitrary filenames and nested outputs from their actual location. Diagnostics remain on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "cool_uri"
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
                "input": "resolutions"
              },
              {
                "input": "balance"
              },
              {
                "input": "balance_args"
              },
              {
                "input": "base_uri"
              },
              {
                "input": "out"
              },
              {
                "input": "field"
              },
              {
                "input": "legacy"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-cool-uri",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cool_uri"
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
            "doc": "Choose one representation for the native cool_uri argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "need-cool-uri",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cool_uri"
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
            "doc": "Provide the required native cool_uri argument for data processing.",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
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
            "label": "Read native command help",
            "doc": "Print the fixed release's help on stdout without data inputs.",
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
                "input": "cool_uri"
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
                "input": "resolutions"
              },
              {
                "input": "balance"
              },
              {
                "input": "balance_args"
              },
              {
                "input": "base_uri"
              },
              {
                "input": "out"
              },
              {
                "input": "field"
              },
              {
                "input": "legacy"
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
                "doc": "Print the fixed release's help on stdout without data inputs.",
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/zoomify",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "pyramid",
            "label": "Build a multiresolution file",
            "doc": "Generate 2 bp and 4 bp matrices. Locate /resolutions/2 and /resolutions/4 in multi.mcool using ls.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "resolutions"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "balance"
              },
              {
                "input": "balance_args"
              },
              {
                "input": "base_uri"
              },
              {
                "input": "field"
              },
              {
                "input": "legacy"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "resolutions"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Generate 2 bp and 4 bp matrices. Locate /resolutions/2 and /resolutions/4 in multi.mcool using ls.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "resolutions"
                    },
                    "value": "2,4"
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "multi.mcool"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pyramid",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                              "input": "legacy"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "legacy"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/zoomify",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          },
          {
            "key": "legacy",
            "label": "Write legacy zoom levels",
            "doc": "Create integer-named zoom groups in legacy.mcool. Inspect group paths before reading a resolution.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cool_uri"
              },
              {
                "input": "legacy"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              },
              {
                "input": "matrix_location"
              },
              {
                "input": "chunksize"
              },
              {
                "input": "resolutions"
              },
              {
                "input": "balance"
              },
              {
                "input": "balance_args"
              },
              {
                "input": "base_uri"
              },
              {
                "input": "field"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "cool_uri"
              },
              {
                "input": "legacy"
              },
              {
                "input": "nproc"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Create integer-named zoom groups in legacy.mcool. Inspect group paths before reading a resolution.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cool_uri"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.cool"
                    }
                  },
                  {
                    "ref": {
                      "input": "legacy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nproc"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "legacy.mcool"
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
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cool_uri"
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
                            "input": "legacy"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "legacy"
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
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
                  "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/cases/zoom-legacy",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Textual output, if any, is captured in capture.stdout. Named files and collection side effects follow the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, warnings, rejected inputs and native exceptions are reported on stderr. Inspect the recorded result as well as the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Inspect the physical HDF5 groups in the output multiresolution file using ls; legacy group names differ.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/image-01/commands.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/native-03/semantic.json",
              "../../../../../../logs/bio/tools/cooler/0.10.4-r1/rev-1/edges-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "One occurrence of each repeatable option is bound here: --base-uri, --field. Additional occurrences require a manual invocation. The named forms describe the documented tasks."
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
