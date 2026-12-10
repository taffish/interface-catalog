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
  "taffish:entryBasis": "The tagged launcher and dispatcher expose the TAFFISH packaging queries and the BUSCO command. The BUSCO 6.1.0 parser, configuration, analysis runners, resource actions and plotting code are from upstream commit 2494e27634eb96a57178cedd60fbafd9f274b36a. Docker and Podman compile the package for linux/amd64. A local resource fixture tested the current odb12.2 release and the two legacy releases, odb12 and odb10. The installed BUSCO executable, configuration selection and assembly-statistics environment setting were checked inside the fixed linux/amd64 image.",
  "taffish:app": {
    "repository": "https://github.com/taffish/busco",
    "name": "busco",
    "version": "6.1.0-r1",
    "command": "taf-busco"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a BUSCO task",
      "doc": "Read the package help on the host. Choose BUSCO help for the native options, or select the assessment, dataset or plot task you need. The assessment image is available for linux/amd64. Docker and Podman select it explicitly. An ARM host running it with either engine needs working amd64 emulation.",
      "baseCommand": [
        "taf-busco",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The host prints the packaged text headed taf-busco 6.1.0-r1. CWL saves it as capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This query leaves standard input unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The host prints the packaged text headed taf-busco 6.1.0-r1. CWL saves it as capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A missing packaged help file makes the launcher exit with an error on stderr."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Both host help aliases returned the help file shipped with this packaging revision."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#dispatcher-help",
            "#busco-help",
            "#busco-version",
            "#assess-file",
            "#assess-file-local",
            "#assess-batch",
            "#assess-batch-local",
            "#from-config",
            "#list-datasets",
            "#download-datasets",
            "#download-collection",
            "#plot"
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
            "key": "show",
            "label": "Choose a BUSCO task",
            "doc": "Run taf-busco --help or taf-busco -h to see package usage and the platform it selects. Use taf-busco busco --help for the options accepted by BUSCO 6.1.0.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This command takes no input data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "completeness": "complete",
                "doc": "Run taf-busco --help or taf-busco -h to see package usage and the platform it selects. Use taf-busco busco --help for the options accepted by BUSCO 6.1.0.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/target/taf-busco-v6.1.0-r1",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The host prints the packaged text headed taf-busco 6.1.0-r1. CWL saves it as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/target/taf-busco-v6.1.0-r1",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A missing packaged help file makes the launcher exit with an error on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/target/taf-busco-v6.1.0-r1",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query with no user-supplied fields. The two result cards cover its response and diagnostics."
        }
      }
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Identify the TAFFISH package",
      "doc": "Display the package version, repository and kind recorded by the tagged launcher.",
      "baseCommand": [
        "taf-busco",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read version: 6.1.0-r1, the package name, kind and canonical repository from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This query leaves standard input unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read version: 6.1.0-r1, the package name, kind and canonical repository from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The tagged version query completes on the host."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/target/taf-busco-v6.1.0-r1"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Both host version aliases reported the exact packaging revision."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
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
            "key": "show",
            "label": "Identify the TAFFISH package",
            "doc": "Run taf-busco --version with no files. The host also accepts -v. Use the BUSCO version form for the native software version.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This command takes no input data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "completeness": "complete",
                "doc": "Run taf-busco --version with no files. The host also accepts -v. Use the BUSCO version form for the native software version.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/target/taf-busco-v6.1.0-r1",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read version: 6.1.0-r1, the package name, kind and canonical repository from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/target/taf-busco-v6.1.0-r1",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The tagged version query completes on the host.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/target/taf-busco-v6.1.0-r1",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query with no user-supplied fields. The two result cards cover its response and diagnostics."
        }
      }
    },
    {
      "id": "#package-compile",
      "class": "CommandLineTool",
      "label": "Inspect the generated launch script",
      "doc": "Preview the shell command produced by the tagged host launcher. The empty command selects the container dispatcher. Supplying busco as the first command selects the installed BUSCO program directly.",
      "baseCommand": [
        "taf-busco",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the generated command in capture.stdout. For Docker and Podman the engine receives --platform linux/amd64 before ghcr.io/taffish/busco:6.1.0-r1. The words after the image name select either taf-busco-entrypoint or the explicitly named busco program. Previewing the command leaves input files untouched.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This query leaves standard input unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the generated command in capture.stdout. For Docker and Podman the engine receives --platform linux/amd64 before ghcr.io/taffish/busco:6.1.0-r1. The words after the image name select either taf-busco-entrypoint or the explicitly named busco program. Previewing the command leaves input files untouched."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Look in the runner log for compiler diagnostics. The preview requires the TAFFISH compiler on the host."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The wrapper accepts an arbitrary command line after --compile. This form binds the empty invocation. The documented manual example previews native help."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/target/taf-busco-v6.1.0-r1"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Six compiled routes on each of Docker and Podman showed the engine platform and the selected command. Compile-only previews did not execute BUSCO."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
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
            "key": "show",
            "label": "Inspect the generated launch script",
            "doc": "Run taf-busco --compile to inspect the dispatcher command. To preview native help, run taf-busco --compile busco --help. In a Docker or Podman preview, find --platform linux/amd64 before the image name and the selected command after it.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This command takes no input data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "completeness": "complete",
                "doc": "Run taf-busco --compile to inspect the dispatcher command. To preview native help, run taf-busco --compile busco --help. In a Docker or Podman preview, find --platform linux/amd64 before the image name and the selected command after it.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/target/taf-busco-v6.1.0-r1",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the generated command in capture.stdout. For Docker and Podman the engine receives --platform linux/amd64 before ghcr.io/taffish/busco:6.1.0-r1. The words after the image name select either taf-busco-entrypoint or the explicitly named busco program. Previewing the command leaves input files untouched.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/target/taf-busco-v6.1.0-r1",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Look in the runner log for compiler diagnostics. The preview requires the TAFFISH compiler on the host.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/target/taf-busco-v6.1.0-r1",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/host-queries-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query with no user-supplied fields. The two result cards cover its response and diagnostics."
        }
      }
    },
    {
      "id": "#dispatcher-help",
      "class": "CommandLineTool",
      "label": "Show the packaged container command summary",
      "doc": "Run the container dispatcher with no arguments to read its short usage. The host help, dispatcher usage and BUSCO program help each describe a different part of the command.",
      "baseCommand": [
        "taf-busco"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The first line in capture.stdout is taf-busco wraps BUSCO v6. The following lines give direct and explicit BUSCO examples.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This query leaves standard input unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The first line in capture.stdout is taf-busco wraps BUSCO v6. The following lines give direct and explicit BUSCO examples."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Container startup errors appear in the runner log. The packaged dispatcher exits zero after printing its summary."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint"
        },
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The tagged release dispatcher or BUSCO source defines this query and its output."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The corresponding dispatcher or native query returned the expected text inside the pinned release image with networking disabled."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/result.json"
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
            "key": "show",
            "label": "Show the packaged container command summary",
            "doc": "Run taf-busco with no arguments. The container prints its short usage. The manual spelling taf-busco -- --help also reaches this message.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This command takes no input data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "completeness": "complete",
                "doc": "Run taf-busco with no arguments. The container prints its short usage. The manual spelling taf-busco -- --help also reaches this message.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/taffish.toml",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The first line in capture.stdout is taf-busco wraps BUSCO v6. The following lines give direct and explicit BUSCO examples.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/taffish.toml",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Container startup errors appear in the runner log. The packaged dispatcher exits zero after printing its summary.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/taffish.toml",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query with no user-supplied fields. The two result cards cover its response and diagnostics."
        }
      }
    },
    {
      "id": "#busco-help",
      "class": "CommandLineTool",
      "label": "Read the native BUSCO options",
      "doc": "Ask the BUSCO program installed in the release image for its argument names and their descriptions.",
      "baseCommand": [
        "taf-busco",
        "busco",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native usage begins with usage: busco and lists the options of BUSCO 6.1.0. Inspect capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This query leaves standard input unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The native usage begins with usage: busco and lists the options of BUSCO 6.1.0. Inspect capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Container launch or program import errors appear in the runner log."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint"
        },
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The tagged release dispatcher or BUSCO source defines this query and its output."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The corresponding dispatcher or native query returned the expected text inside the pinned release image with networking disabled."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/result.json"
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
            "key": "show",
            "label": "Read the native BUSCO options",
            "doc": "Run taf-busco busco --help with no data or lineage dataset. Passing busco first selects the program in the image.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This command takes no input data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "completeness": "complete",
                "doc": "Run taf-busco busco --help with no data or lineage dataset. Passing busco first selects the program in the image.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/taffish.toml",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native usage begins with usage: busco and lists the options of BUSCO 6.1.0. Inspect capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/taffish.toml",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Container launch or program import errors appear in the runner log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/taffish.toml",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query with no user-supplied fields. The two result cards cover its response and diagnostics."
        }
      }
    },
    {
      "id": "#busco-version",
      "class": "CommandLineTool",
      "label": "Read the native BUSCO version",
      "doc": "Identify the upstream software that will perform the assessment.",
      "baseCommand": [
        "taf-busco",
        "busco",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The installed program reports BUSCO 6.1.0. Inspect capture.stdout for its version.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This query leaves standard input unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The installed program reports BUSCO 6.1.0. Inspect capture.stdout for its version."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Container launch or program import errors appear in the runner log."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint"
        },
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The tagged release dispatcher or BUSCO source defines this query and its output."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/_version.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The corresponding dispatcher or native query returned the expected text inside the pinned release image with networking disabled."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/result.json"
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
            "key": "show",
            "label": "Read the native BUSCO version",
            "doc": "Run taf-busco busco --version with no data or lineage files. The wrapper forwards these words to the native program.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This command takes no input data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "completeness": "complete",
                "doc": "Run taf-busco busco --version with no data or lineage files. The wrapper forwards these words to the native program.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/taffish.toml",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/_version.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The installed program reports BUSCO 6.1.0. Inspect capture.stdout for its version.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/taffish.toml",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/_version.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Container launch or program import errors appear in the runner log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/docker/taf-busco-entrypoint",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/package/taffish.toml",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/_version.py"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query with no user-supplied fields. The two result cards cover its response and diagnostics."
        }
      }
    },
    {
      "id": "#assess-file",
      "class": "CommandLineTool",
      "label": "Assess one FASTA file by lineage name or automatic selection",
      "doc": "Supply one FASTA file in the sequence space of the chosen mode. Use a lineage name or choose automatic placement with the required reference resources. For a staged lineage directory choose the local-lineage form.",
      "baseCommand": [
        "taf-busco",
        "busco"
      ],
      "inputs": [
        {
          "id": "config",
          "label": "BUSCO configuration file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a BUSCO INI file before applying the supplied run options.\nValue: A readable file with a [busco_run] section and optional tool sections.\nIf omitted: A readable BUSCO_CONFIG_FILE selects the configuration. If unset or empty, the packaged program checks /usr/local/share/busco/config.ini. That file is absent in the fixed image, so built-in settings apply. A nonempty unreadable environment path also selects the built-in settings.\nConditions: Paths named inside the file must be visible in the container. A staged INI file does not stage those additional paths.\nExample: settings/assessment.ini",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "input",
          "label": "Input sequences",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the sequences to score against the lineage's marker groups.\nValue: One FASTA file with genomic DNA, transcript DNA or amino acids matching the mode.\nIf omitted: The analysis requires an input either on the command line or in the configuration file.\nConditions: The program expects a filesystem input. A stdin stream alone does not supply the file.\nExample: assemblies/plant.fa",
          "taffish:cli": {
            "origin": "local",
            "long": "--in",
            "short": "-i"
          }
        },
        {
          "id": "mode",
          "label": "Sequence type and assessment mode",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "genome",
                "geno",
                "genomes",
                "Genome",
                "Genomes",
                "Geno",
                "transcriptome",
                "tran",
                "transcriptomes",
                "trans",
                "Transcriptome",
                "Transcriptomes",
                "Tran",
                "Trans",
                "proteins",
                "prot",
                "protein",
                "Proteins",
                "Protein",
                "Prot",
                "proteome",
                "proteomes",
                "Proteome",
                "Proteomes"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--mode"
          },
          "doc": "Purpose: Choose genomic DNA assembly, assembled transcripts or a protein gene set.\nValue: The canonical values are genome, transcriptome and proteins. The alternatives listed are the exact case-sensitive synonyms accepted by this release.\nIf omitted: An effective mode is mandatory through the command line or configuration.\nConditions: Use the same sequence type throughout a batch. Protein mode expects translated amino acid sequences.\nExample: proteins",
          "taffish:cli": {
            "origin": "local",
            "long": "--mode",
            "short": "-m"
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
            "position": 4,
            "prefix": "--lineage_dataset",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the reference marker set and the denominator used in the completeness summary.\nValue: A BUSCO lineage name such as eukaryota_odb12.2. A bare name is expanded using the configured dataset release.\nIf omitted: With no effective lineage setting BUSCO automatically selects a dataset.\nConditions: An explicit lineage overrides all automatic-lineage flags. In offline mode the chosen data and any additional resources must exist. A local path with a release suffix avoids implicit renaming.\nExample: eukaryota_odb12.2",
          "taffish:cli": {
            "origin": "local",
            "long": "--lineage_dataset",
            "short": "-l"
          }
        },
        {
          "id": "auto",
          "label": "Select a lineage automatically",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--auto-lineage"
          },
          "doc": "Purpose: Use the general placement search to select the reference lineage.\nValue: A switch with no argument.\nIf omitted: Without any effective lineage, general auto-lineage is already selected.\nConditions: An explicit lineage takes priority. Selecting both restricted searches restores the general search. Offline placement requires its reference files and lineages.\nExample: Enable --auto-lineage.",
          "taffish:cli": {
            "origin": "local",
            "long": "--auto-lineage"
          }
        },
        {
          "id": "auto_euk",
          "label": "Search eukaryotic lineages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--auto-lineage-euk"
          },
          "doc": "Purpose: Use the eukaryotic tree to select the reference lineage.\nValue: A switch with no argument.\nIf omitted: Without any effective lineage, general auto-lineage is already selected.\nConditions: An explicit lineage takes priority. Selecting both restricted searches restores the general search. Offline placement requires its reference files and lineages.\nExample: Enable --auto-lineage-euk.",
          "taffish:cli": {
            "origin": "local",
            "long": "--auto-lineage-euk"
          }
        },
        {
          "id": "auto_prok",
          "label": "Search prokaryotic lineages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--auto-lineage-prok"
          },
          "doc": "Purpose: Use the non-eukaryotic trees to select the reference lineage.\nValue: A switch with no argument.\nIf omitted: Without any effective lineage, general auto-lineage is already selected.\nConditions: An explicit lineage takes priority. Selecting both restricted searches restores the general search. Offline placement requires its reference files and lineages.\nExample: Enable --auto-lineage-prok.",
          "taffish:cli": {
            "origin": "local",
            "long": "--auto-lineage-prok"
          }
        },
        {
          "id": "out",
          "label": "Run name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the results directory and the top-level summary copies.\nValue: A short directory name, usually without a slash.\nIf omitted: With no name in the configuration, BUSCO uses BUSCO_ followed by the input basename, including its extension.\nConditions: Use a simple name to keep outputs and logs together under --out_path. BUSCO strips leading and trailing slashes. If an interior slash remains, the initial run directory uses that path, while the final log and batch paths also include --out_path. Existing directories require an explicit reuse decision.\nExample: plant_check",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-o"
          }
        },
        {
          "id": "out_path",
          "label": "Parent of the results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "--out_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where BUSCO creates the named run directory.\nValue: A path writable from inside the container.\nIf omitted: The built-in parent is the working directory.\nConditions: Use a simple --out name. To retrieve results outside the CWL work directory, make the destination visible to the wrapper and inspect it directly.\nExample: results",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_path"
          }
        },
        {
          "id": "cpu",
          "label": "CPU count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--cpu"
          },
          "doc": "Purpose: Pass the thread or core count to the selected analysis components.\nValue: An integer number of cores.\nIf omitted: The built-in value is 1.\nConditions: Match the available allocation. Different analysis stages may use different amounts of CPU.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu",
            "short": "-c"
          }
        },
        {
          "id": "datasets_version",
          "label": "OrthoDB dataset release",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--datasets_version",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset release used to expand an unversioned lineage name or select automatic reference datasets.\nValue: A release name such as odb12.2, odb12 or odb10.\nIf omitted: BUSCO 6.1.0 uses odb12.2 unless the configuration or explicit lineage supplies another release.\nConditions: An explicit _odb suffix with an integer or decimal version sets the lineage's own release and takes precedence. A bare name inherits the configured release. This version rejects explicitly selected lineage releases earlier than odb10.\nExample: odb12.2",
          "taffish:cli": {
            "origin": "local",
            "long": "--datasets_version"
          }
        },
        {
          "id": "download_path",
          "label": "Local BUSCO resource cache",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--download_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Locate the lineage, placement and information subdirectories used by BUSCO.\nValue: A path as seen from inside the container. A named cached dataset belongs under its lineages subdirectory.\nIf omitted: BUSCO uses busco_downloads below its working directory unless the configuration overrides it.\nConditions: A new cache needs a writable parent. A local lineage directory can be named directly. Automatic selection needs the relevant placement and reference resources as well.\nExample: busco_downloads",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_path"
          }
        },
        {
          "id": "download_base_url",
          "label": "BUSCO resource server",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--download_base_url",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Look up version metadata and resources at a chosen BUSCO-compatible mirror.\nValue: A base URL for a mirror serving file_versions.tsv and the category layout.\nIf omitted: BUSCO uses its configured server, with https://busco-data.ezlab.org/v5/data/ as its built-in value.\nConditions: The normal online analysis may refresh the cache. For a disconnected assessment use local resources and --offline.\nExample: https://busco-data.ezlab.org/v5/data/",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_base_url"
          }
        },
        {
          "id": "offline",
          "label": "Use locally available assessment resources",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--offline"
          },
          "doc": "Purpose: Read assessment lineages and placement data from local paths or the cache.\nValue: A switch with no following value.\nIf omitted: An assessment normally consults the resource server.\nConditions: Prepare all resources for the selected mode. Anonymous run reporting has its own switch, --opt-out-run-stats.\nExample: Enable --offline.",
          "taffish:cli": {
            "origin": "local",
            "long": "--offline"
          }
        },
        {
          "id": "opt_out",
          "label": "Opt out of anonymous run reporting",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--opt-out-run-stats"
          },
          "doc": "Purpose: Skip the assessment's final run-statistics collection and HTTP submission.\nValue: A switch with no following value.\nIf omitted: BUSCO normally attempts to collect and post run statistics, including after some failures.\nConditions: This option does not select offline dataset loading. Set --offline separately for an assessment using only local resources.\nExample: Enable --opt-out-run-stats.",
          "taffish:cli": {
            "origin": "local",
            "long": "--opt-out-run-stats"
          }
        },
        {
          "id": "force",
          "label": "Replace a previous results directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--force"
          },
          "doc": "Purpose: Recursively remove an existing run directory before starting a fresh run.\nValue: A switch with no following value.\nIf omitted: BUSCO normally rejects an existing run unless restart is selected.\nConditions: Confirm the resolved output path. Force takes priority when restart is also present. An input error can occur after the old output has been removed.\nExample: Enable --force.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          }
        },
        {
          "id": "restart",
          "label": "Resume a previous run",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--restart"
          },
          "doc": "Purpose: Reuse the existing run directory and available intermediate files.\nValue: A switch with no following value.\nIf omitted: A normal new run expects a fresh output directory.\nConditions: Use the same run identity and compatible inputs. If the directory is absent, BUSCO warns and turns restart off. Force takes priority if both are enabled.\nExample: Enable --restart.",
          "taffish:cli": {
            "origin": "local",
            "long": "--restart",
            "short": "-r"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce console logging",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress subsequent INFO messages on stdout.\nValue: A switch with no following value.\nIf omitted: The program reports progress on its console streams.\nConditions: Inspect logs/busco.log for the detailed record when available.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "tar",
          "label": "Archive selected intermediate directories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--tar"
          },
          "doc": "Purpose: Compress the selected sequence, HMMER and applicable predictor output directories after the run.\nValue: A switch with no following value.\nIf omitted: These directories ordinarily remain unpacked.\nConditions: Use the archives when inspecting compressed intermediates. The short summaries and marker table have their own locations.\nExample: Enable --tar.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tar"
          }
        },
        {
          "id": "augustus",
          "label": "Use the AUGUSTUS genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--augustus"
          },
          "doc": "Purpose: Select BUSCO's AUGUSTUS route for a eukaryotic genome assessment.\nValue: A switch with no following value.\nIf omitted: With no predictor selection BUSCO uses Miniprot for a eukaryotic genome.\nConditions: AUGUSTUS parameters or a species value also select this route. When AUGUSTUS and MetaEuk are both set in a eukaryotic genome run, AUGUSTUS takes priority.\nExample: Enable --augustus.",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus"
          }
        },
        {
          "id": "augustus_species",
          "label": "AUGUSTUS species model",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--augustus_species",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the model BUSCO provides to its AUGUSTUS prediction stage.\nValue: One installed AUGUSTUS species identifier.\nIf omitted: On the AUGUSTUS route the lineage configuration can supply the species.\nConditions: A nonempty species explicitly selects the AUGUSTUS route for eukaryotic genome input. The corresponding model must be available.\nExample: arabidopsis",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus_species"
          }
        },
        {
          "id": "augustus_parameters",
          "label": "Additional BUSCO-managed AUGUSTUS settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--augustus_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a single settings string through BUSCO's own AUGUSTUS parameter parser.\nValue: One string of accepted --name=value entries separated by spaces. Enclose the whole setting in literal double quotes in the field so argparse accepts the separate dash-leading value. BUSCO strips the outer quote characters.\nIf omitted: BUSCO supplies its configured values without an extra settings string.\nConditions: The release parser splits on a space followed by two hyphens. Multiple comma-separated assignments illustrated in the CLI help do not pass this parser. A nonempty string selects the AUGUSTUS route.\nExample: \"--genemodel=complete\" (include the two quote characters in the field)",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus_parameters"
          }
        },
        {
          "id": "long",
          "label": "Use extended AUGUSTUS training",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--long"
          },
          "doc": "Purpose: Run the longer optimization step of the BUSCO AUGUSTUS retraining route.\nValue: A switch with no following value.\nIf omitted: Extended optimization is disabled.\nConditions: This setting applies to an AUGUSTUS genome assessment. Selecting --long alone does not select the predictor.\nExample: Enable --long.",
          "taffish:cli": {
            "origin": "local",
            "long": "--long"
          }
        },
        {
          "id": "metaeuk",
          "label": "Use the MetaEuk genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--metaeuk"
          },
          "doc": "Purpose: Select BUSCO's MetaEuk predictor for a eukaryotic genome assessment.\nValue: A switch with no following value.\nIf omitted: A eukaryotic genome normally uses Miniprot.\nConditions: The selected domain and input mode determine the actual route. Eukaryotic transcriptome assessment already uses its MetaEuk route.\nExample: Enable --metaeuk.",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk"
          }
        },
        {
          "id": "metaeuk_parameters",
          "label": "MetaEuk first-pass settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--metaeuk_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass extra options through BUSCO's own parameter parser for the first MetaEuk pass.\nValue: One string of accepted -name=value or --name=value assignments separated by spaces. Include literal double quotes around the whole string in this field. BUSCO strips those quotes after its option parser receives the value.\nIf omitted: The first pass uses its BUSCO and lineage settings.\nConditions: Select a mode that uses MetaEuk. BUSCO splits on a space followed by a hyphen. An unsupported name can be ignored with a warning.\nExample: \"-s=5.7\" (including the quotes)",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk_parameters"
          }
        },
        {
          "id": "metaeuk_rerun_parameters",
          "label": "MetaEuk second-pass settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--metaeuk_rerun_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass extra options through BUSCO's own parameter parser for the second MetaEuk pass.\nValue: One string of accepted -name=value or --name=value assignments separated by spaces. Include literal double quotes around the whole string in this field. BUSCO strips those quotes after its option parser receives the value.\nIf omitted: The second pass uses its BUSCO and lineage settings.\nConditions: Select a mode that uses MetaEuk. BUSCO splits on a space followed by a hyphen. An unsupported name can be ignored with a warning.\nExample: \"-s=7.5\" (including the quotes)",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk_rerun_parameters"
          }
        },
        {
          "id": "miniprot",
          "label": "Select the Miniprot genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--miniprot"
          },
          "doc": "Purpose: Request the Miniprot mapping route for a compatible genome and lineage.\nValue: A switch with no following value.\nIf omitted: Eukaryotic genomes already default to Miniprot. Other selected domains can have a different default.\nConditions: The release checks for a suitable protein reference when requested for a non-odb10 prokaryotic genome dataset. This switch does not select a protein-input mode.\nExample: Enable --miniprot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--miniprot"
          }
        },
        {
          "id": "evalue",
          "label": "BLAST search E-value cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--evalue"
          },
          "doc": "Purpose: Set the E-value cutoff on a BUSCO route that uses a BLAST search.\nValue: A numeric E-value, including a decimal or scientific notation.\nIf omitted: The built-in cutoff for applicable searches is 0.001.\nConditions: It applies to search routes such as the AUGUSTUS genome route. The proteins route does not use a BLAST candidate search.\nExample: 0.0001",
          "taffish:cli": {
            "origin": "local",
            "long": "--evalue",
            "short": "-e"
          }
        },
        {
          "id": "limit",
          "label": "Candidate regions examined per marker",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--limit"
          },
          "doc": "Purpose: Control how many candidate regions a BUSCO BLAST search considers for one marker.\nValue: An integer candidate-region count.\nIf omitted: The built-in setting on applicable routes is 3.\nConditions: Use a BLAST-based route. The source includes a 1–20 limit checker, but the public parser accepts integers without enforcing that range itself.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--limit"
          }
        },
        {
          "id": "skip_bbtools",
          "label": "Skip assembly statistics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--skip_bbtools"
          },
          "doc": "Purpose: Omit the BBTools assembly-statistics step of a genome assessment.\nValue: A switch with no following value.\nIf omitted: Genome runs normally request the assembly statistics.\nConditions: N50 and scaffold-composition outputs depend on running this step. When enabled, this packaged BUSCO accepts a nonempty BUSCO_BBTOOLS_MEMORY value in its process environment, such as 512m, to set the memory for assembly statistics. The marker-completeness denominator is independent of that setting.\nExample: Enable --skip_bbtools.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip_bbtools"
          }
        },
        {
          "id": "contig_break",
          "label": "Contiguous N threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--contig_break"
          },
          "doc": "Purpose: Set the run of ambiguous N bases that the assembly-statistics stage treats as a contig break.\nValue: An integer number of consecutive N bases.\nIf omitted: The built-in threshold is 10.\nConditions: Applies when the genome statistics step runs. It changes the assembly statistics, not the denominator of the BUSCO marker percentages.\nExample: 10",
          "taffish:cli": {
            "origin": "local",
            "long": "--contig_break"
          }
        },
        {
          "id": "scaffold_composition",
          "label": "Write per-scaffold base composition",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--scaffold_composition"
          },
          "doc": "Purpose: Request per-scaffold A, C, G, T and N content from the genome statistics stage.\nValue: A switch with no following value.\nIf omitted: BUSCO does not request the per-scaffold composition table.\nConditions: The statistics step must run. Inspect run_<lineage>/bbtools_output/scaffold_composition.txt.\nExample: Enable --scaffold_composition.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scaffold_composition"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "BUSCO summaries and marker tables under the CWL work directory",
          "doc": "Collect the named reports for the ordinary single-level run location. Other output locations remain accessible through the run directory.",
          "outputBinding": {
            "glob": [
              "*/short_summary.*.json",
              "*/short_summary.*.txt",
              "*/run_*/full_table.tsv",
              "*/run_*/missing_busco_list.tsv"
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
          "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Configuration, program or child-process failures may appear in the console streams and detailed run log."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Results written to other paths, other nesting depths, cache updates and intermediate files require direct inspection. Standard error remains in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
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
                "input": "config"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "auto"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "genome",
            "label": "Assess assembled genomic DNA with a named lineage",
            "doc": "Use assembled genomic DNA in one FASTA file. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "config"
              },
              {
                "input": "auto"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use assembled genomic DNA in one FASTA file. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  }
                ]
              },
              {
                "key": "assembly-statistics",
                "doc": "Write a per-scaffold composition table while collecting assembly metrics.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "scaffold_composition"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "contig_break"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "cpu"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "augustus",
                "doc": "Use an installed plant species model and the longer AUGUSTUS training route on a compatible eukaryotic lineage.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "augustus"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "augustus_species"
                    },
                    "value": "arabidopsis"
                  },
                  {
                    "ref": {
                      "input": "augustus_parameters"
                    },
                    "value": "\"--genemodel=complete\""
                  },
                  {
                    "ref": {
                      "input": "long"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "evalue"
                    },
                    "value": 0.0001
                  },
                  {
                    "ref": {
                      "input": "limit"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "metaeuk",
                "doc": "Select BUSCO's MetaEuk route and give its two passes separate parameter strings.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "metaeuk"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "metaeuk_parameters"
                    },
                    "value": "\"-s=5.7\""
                  },
                  {
                    "ref": {
                      "input": "metaeuk_rerun_parameters"
                    },
                    "value": "\"-s=7.5\""
                  }
                ]
              },
              {
                "key": "mapping",
                "doc": "Use the Miniprot route with a compatible eukaryotic genome lineage and skip assembly statistics.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "miniprot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_bbtools"
                    },
                    "value": true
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "geno"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Geno"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/runtime-cases-02/cases.json",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/busco_tools/bbtools.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
            ]
          },
          {
            "key": "automatic-genome",
            "label": "Select a lineage for assembled genomic DNA",
            "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              },
              {
                "input": "config"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "auto"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "implicit",
                "doc": "A configuration without any lineage or placement flags selects general auto-lineage by default.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  }
                ]
              },
              {
                "key": "eukaryotes",
                "doc": "Restrict placement for plant data to the eukaryotic tree; the chosen reference and placement files must be available.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "auto_euk"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "prokaryotes",
                "doc": "Use a bacterial assembly and restrict placement to the prokaryotic search. Supply the matching domain resources.",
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
                      "location": "assemblies/bacterium.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "auto_prok"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-automatic-genome",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "geno"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Geno"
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
                          "input": "lineage"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "transcriptome",
            "label": "Assess assembled transcript DNA with a named lineage",
            "doc": "Use assembled transcript DNA in one FASTA file. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "config"
              },
              {
                "input": "auto"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use assembled transcript DNA in one FASTA file. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "location": "transcripts/plant_transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "Write the summaries under results/plant_check, then archive selected intermediates. The parent must be writable.",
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
                      "location": "transcripts/plant_transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_check"
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tar"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "resume",
                "doc": "Resume compatible partial output in the existing plant_resume run directory.",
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
                      "location": "transcripts/plant_transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_resume"
                  },
                  {
                    "ref": {
                      "input": "restart"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-transcriptome",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "trans"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Trans"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "automatic-transcriptome",
            "label": "Select a lineage for assembled transcript DNA",
            "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              },
              {
                "input": "config"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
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
                      "location": "transcripts/plant_transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "auto"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "implicit",
                "doc": "A configuration without any lineage or placement flags selects general auto-lineage by default.",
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
                      "location": "transcripts/plant_transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  }
                ]
              },
              {
                "key": "eukaryotes",
                "doc": "Restrict placement for plant data to the eukaryotic tree; the chosen reference and placement files must be available.",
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
                      "location": "transcripts/plant_transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "auto_euk"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-automatic-transcriptome",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "trans"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Trans"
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
                          "input": "lineage"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "proteins",
            "label": "Assess amino acid sequences from an annotated gene set with a named lineage",
            "doc": "Use amino acid sequences from an annotated gene set in one FASTA file. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "config"
              },
              {
                "input": "auto"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use amino acid sequences from an annotated gene set in one FASTA file. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  }
                ]
              },
              {
                "key": "offline",
                "doc": "Use the prepared local resources and disable run-statistics reporting.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "download_path"
                    },
                    "value": "busco_downloads"
                  }
                ]
              },
              {
                "key": "replace",
                "doc": "Start over in the disposable plant_scratch run directory. BUSCO recursively removes existing contents.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_scratch"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Read a BUSCO INI and pass explicit protein input, lineage and mode. The named file supplies any additional settings.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings/assessment.ini"
                    }
                  }
                ]
              },
              {
                "key": "versioned-cache",
                "doc": "Select legacy odb12 explicitly for the bare name eukaryota. This resolves eukaryota_odb12. The current default would select eukaryota_odb12.2.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota"
                  },
                  {
                    "ref": {
                      "input": "datasets_version"
                    },
                    "value": "odb12"
                  },
                  {
                    "ref": {
                      "input": "download_base_url"
                    },
                    "value": "https://busco-data.ezlab.org/v5/data/"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-proteins",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteomes"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "automatic-proteins",
            "label": "Select a lineage for amino acid sequences from an annotated gene set",
            "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              },
              {
                "input": "config"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "auto"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "implicit",
                "doc": "A configuration without any lineage or placement flags selects general auto-lineage by default.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  }
                ]
              },
              {
                "key": "eukaryotes",
                "doc": "Restrict placement for plant data to the eukaryotic tree; the chosen reference and placement files must be available.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "auto_euk"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-automatic-proteins",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteomes"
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
                          "input": "lineage"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Configuration, program or child-process failures may appear in the console streams and detailed run log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "summaries",
            "label": "Read complete, single-copy, duplicated, fragmented and missing markers",
            "doc": "Open run_<lineage>/short_summary.json or short_summary.txt. The run directory also receives short_summary.specific.<lineage>.<run>.json and .txt. In JSON, results.n_markers counts markers in the selected lineage cutoff table. Complete counts single-copy and duplicated marker groups. Each displayed percentage is calculated from the group count and n_markers and rounded to one decimal. One duplicated group can have several hit rows. Compare the input, lineage name and creation date before comparing runs. For a Miniprot genome result, internal_stop_codon_percent uses complete marker groups as its denominator. A duplicated group contributes once if any visited copy has an internal stop. When present, avg_identity is a rounded fraction from the alignments visited by this release. Inspection of a duplicated group stops at the first flagged copy, so later copies may be absent from that mean. Use the results object in short_summary.json for these additional values.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
            ]
          },
          {
            "key": "markers",
            "label": "Check individual marker calls",
            "doc": "Read run_<lineage>/full_table.tsv for each marker's status and any associated hits. Use missing_busco_list.tsv in the same directory to identify missing marker IDs. The summary denominator counts markers rather than input sequences, assembly bases or rows in the full table.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "run-files",
            "label": "Review the run log and conditional outputs",
            "doc": "With a simple run name, inspect <out_path>/<out>/logs/busco.log, the original FASTA and any supplied INI file. For a nested run name, the diagnostic log still uses that full <out_path>/<out>/logs path, even when the initial assessment directory is elsewhere. The run directory can also contain busco_sequences, predictor intermediates and conditional assembly statistics. Automatic selection may emit both generic and specific summaries. BUSCO checks existing output before validating the input file. Force can remove an old run even when the new input is missing.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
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
      "id": "#assess-file-local",
      "class": "CommandLineTool",
      "label": "Assess one FASTA file with a local lineage directory",
      "doc": "Supply one FASTA file in the sequence space of the chosen mode. Select an unpacked lineage directory with dataset.cfg and the dataset resources.",
      "baseCommand": [
        "taf-busco",
        "busco"
      ],
      "inputs": [
        {
          "id": "config",
          "label": "BUSCO configuration file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a BUSCO INI file before applying the supplied run options.\nValue: A readable file with a [busco_run] section and optional tool sections.\nIf omitted: A readable BUSCO_CONFIG_FILE selects the configuration. If unset or empty, the packaged program checks /usr/local/share/busco/config.ini. That file is absent in the fixed image, so built-in settings apply. A nonempty unreadable environment path also selects the built-in settings.\nConditions: Paths named inside the file must be visible in the container. A staged INI file does not stage those additional paths.\nExample: settings/assessment.ini",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "input",
          "label": "Input sequences",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the sequences to score against the lineage's marker groups.\nValue: One FASTA file with genomic DNA, transcript DNA or amino acids matching the mode.\nIf omitted: The analysis requires an input either on the command line or in the configuration file.\nConditions: The program expects a filesystem input. A stdin stream alone does not supply the file.\nExample: assemblies/plant.fa",
          "taffish:cli": {
            "origin": "local",
            "long": "--in",
            "short": "-i"
          }
        },
        {
          "id": "mode",
          "label": "Sequence type and assessment mode",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "genome",
                "geno",
                "genomes",
                "Genome",
                "Genomes",
                "Geno",
                "transcriptome",
                "tran",
                "transcriptomes",
                "trans",
                "Transcriptome",
                "Transcriptomes",
                "Tran",
                "Trans",
                "proteins",
                "prot",
                "protein",
                "Proteins",
                "Protein",
                "Prot",
                "proteome",
                "proteomes",
                "Proteome",
                "Proteomes"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--mode"
          },
          "doc": "Purpose: Choose genomic DNA assembly, assembled transcripts or a protein gene set.\nValue: The canonical values are genome, transcriptome and proteins. The alternatives listed are the exact case-sensitive synonyms accepted by this release.\nIf omitted: An effective mode is mandatory through the command line or configuration.\nConditions: Use the same sequence type throughout a batch. Protein mode expects translated amino acid sequences.\nExample: proteins",
          "taffish:cli": {
            "origin": "local",
            "long": "--mode",
            "short": "-m"
          }
        },
        {
          "id": "lineage",
          "label": "Unpacked lineage directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--lineage_dataset",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the reference marker set and the denominator used in the completeness summary.\nValue: A directory containing dataset.cfg and the lineage files. Preserve a name such as eukaryota_odb12.2.\nIf omitted: With no effective lineage setting BUSCO automatically selects a dataset.\nConditions: An explicit lineage overrides all automatic-lineage flags. In offline mode the chosen data and any additional resources must exist. A local path with a release suffix avoids implicit renaming.\nExample: lineages/eukaryota_odb12.2",
          "taffish:cli": {
            "origin": "local",
            "long": "--lineage_dataset",
            "short": "-l"
          }
        },
        {
          "id": "out",
          "label": "Run name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the results directory and the top-level summary copies.\nValue: A short directory name, usually without a slash.\nIf omitted: With no name in the configuration, BUSCO uses BUSCO_ followed by the input basename, including its extension.\nConditions: Use a simple name to keep outputs and logs together under --out_path. BUSCO strips leading and trailing slashes. If an interior slash remains, the initial run directory uses that path, while the final log and batch paths also include --out_path. Existing directories require an explicit reuse decision.\nExample: plant_check",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-o"
          }
        },
        {
          "id": "out_path",
          "label": "Parent of the results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--out_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where BUSCO creates the named run directory.\nValue: A path writable from inside the container.\nIf omitted: The built-in parent is the working directory.\nConditions: Use a simple --out name. To retrieve results outside the CWL work directory, make the destination visible to the wrapper and inspect it directly.\nExample: results",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_path"
          }
        },
        {
          "id": "cpu",
          "label": "CPU count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--cpu"
          },
          "doc": "Purpose: Pass the thread or core count to the selected analysis components.\nValue: An integer number of cores.\nIf omitted: The built-in value is 1.\nConditions: Match the available allocation. Different analysis stages may use different amounts of CPU.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu",
            "short": "-c"
          }
        },
        {
          "id": "datasets_version",
          "label": "OrthoDB dataset release",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--datasets_version",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset release used to expand an unversioned lineage name or select automatic reference datasets.\nValue: A release name such as odb12.2, odb12 or odb10.\nIf omitted: BUSCO 6.1.0 uses odb12.2 unless the configuration or explicit lineage supplies another release.\nConditions: An explicit _odb suffix with an integer or decimal version sets the lineage's own release and takes precedence. A bare name inherits the configured release. This version rejects explicitly selected lineage releases earlier than odb10.\nExample: odb12.2",
          "taffish:cli": {
            "origin": "local",
            "long": "--datasets_version"
          }
        },
        {
          "id": "download_path",
          "label": "Local BUSCO resource cache",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "--download_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Locate the lineage, placement and information subdirectories used by BUSCO.\nValue: A path as seen from inside the container. A named cached dataset belongs under its lineages subdirectory.\nIf omitted: BUSCO uses busco_downloads below its working directory unless the configuration overrides it.\nConditions: A new cache needs a writable parent. A local lineage directory can be named directly. Automatic selection needs the relevant placement and reference resources as well.\nExample: busco_downloads",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_path"
          }
        },
        {
          "id": "download_base_url",
          "label": "BUSCO resource server",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--download_base_url",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Look up version metadata and resources at a chosen BUSCO-compatible mirror.\nValue: A base URL for a mirror serving file_versions.tsv and the category layout.\nIf omitted: BUSCO uses its configured server, with https://busco-data.ezlab.org/v5/data/ as its built-in value.\nConditions: The normal online analysis may refresh the cache. For a disconnected assessment use local resources and --offline.\nExample: https://busco-data.ezlab.org/v5/data/",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_base_url"
          }
        },
        {
          "id": "offline",
          "label": "Use locally available assessment resources",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--offline"
          },
          "doc": "Purpose: Read assessment lineages and placement data from local paths or the cache.\nValue: A switch with no following value.\nIf omitted: An assessment normally consults the resource server.\nConditions: Prepare all resources for the selected mode. Anonymous run reporting has its own switch, --opt-out-run-stats.\nExample: Enable --offline.",
          "taffish:cli": {
            "origin": "local",
            "long": "--offline"
          }
        },
        {
          "id": "opt_out",
          "label": "Opt out of anonymous run reporting",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--opt-out-run-stats"
          },
          "doc": "Purpose: Skip the assessment's final run-statistics collection and HTTP submission.\nValue: A switch with no following value.\nIf omitted: BUSCO normally attempts to collect and post run statistics, including after some failures.\nConditions: This option does not select offline dataset loading. Set --offline separately for an assessment using only local resources.\nExample: Enable --opt-out-run-stats.",
          "taffish:cli": {
            "origin": "local",
            "long": "--opt-out-run-stats"
          }
        },
        {
          "id": "force",
          "label": "Replace a previous results directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--force"
          },
          "doc": "Purpose: Recursively remove an existing run directory before starting a fresh run.\nValue: A switch with no following value.\nIf omitted: BUSCO normally rejects an existing run unless restart is selected.\nConditions: Confirm the resolved output path. Force takes priority when restart is also present. An input error can occur after the old output has been removed.\nExample: Enable --force.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          }
        },
        {
          "id": "restart",
          "label": "Resume a previous run",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--restart"
          },
          "doc": "Purpose: Reuse the existing run directory and available intermediate files.\nValue: A switch with no following value.\nIf omitted: A normal new run expects a fresh output directory.\nConditions: Use the same run identity and compatible inputs. If the directory is absent, BUSCO warns and turns restart off. Force takes priority if both are enabled.\nExample: Enable --restart.",
          "taffish:cli": {
            "origin": "local",
            "long": "--restart",
            "short": "-r"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce console logging",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress subsequent INFO messages on stdout.\nValue: A switch with no following value.\nIf omitted: The program reports progress on its console streams.\nConditions: Inspect logs/busco.log for the detailed record when available.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "tar",
          "label": "Archive selected intermediate directories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--tar"
          },
          "doc": "Purpose: Compress the selected sequence, HMMER and applicable predictor output directories after the run.\nValue: A switch with no following value.\nIf omitted: These directories ordinarily remain unpacked.\nConditions: Use the archives when inspecting compressed intermediates. The short summaries and marker table have their own locations.\nExample: Enable --tar.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tar"
          }
        },
        {
          "id": "augustus",
          "label": "Use the AUGUSTUS genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--augustus"
          },
          "doc": "Purpose: Select BUSCO's AUGUSTUS route for a eukaryotic genome assessment.\nValue: A switch with no following value.\nIf omitted: With no predictor selection BUSCO uses Miniprot for a eukaryotic genome.\nConditions: AUGUSTUS parameters or a species value also select this route. When AUGUSTUS and MetaEuk are both set in a eukaryotic genome run, AUGUSTUS takes priority.\nExample: Enable --augustus.",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus"
          }
        },
        {
          "id": "augustus_species",
          "label": "AUGUSTUS species model",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--augustus_species",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the model BUSCO provides to its AUGUSTUS prediction stage.\nValue: One installed AUGUSTUS species identifier.\nIf omitted: On the AUGUSTUS route the lineage configuration can supply the species.\nConditions: A nonempty species explicitly selects the AUGUSTUS route for eukaryotic genome input. The corresponding model must be available.\nExample: arabidopsis",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus_species"
          }
        },
        {
          "id": "augustus_parameters",
          "label": "Additional BUSCO-managed AUGUSTUS settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--augustus_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a single settings string through BUSCO's own AUGUSTUS parameter parser.\nValue: One string of accepted --name=value entries separated by spaces. Enclose the whole setting in literal double quotes in the field so argparse accepts the separate dash-leading value. BUSCO strips the outer quote characters.\nIf omitted: BUSCO supplies its configured values without an extra settings string.\nConditions: The release parser splits on a space followed by two hyphens. Multiple comma-separated assignments illustrated in the CLI help do not pass this parser. A nonempty string selects the AUGUSTUS route.\nExample: \"--genemodel=complete\" (include the two quote characters in the field)",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus_parameters"
          }
        },
        {
          "id": "long",
          "label": "Use extended AUGUSTUS training",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--long"
          },
          "doc": "Purpose: Run the longer optimization step of the BUSCO AUGUSTUS retraining route.\nValue: A switch with no following value.\nIf omitted: Extended optimization is disabled.\nConditions: This setting applies to an AUGUSTUS genome assessment. Selecting --long alone does not select the predictor.\nExample: Enable --long.",
          "taffish:cli": {
            "origin": "local",
            "long": "--long"
          }
        },
        {
          "id": "metaeuk",
          "label": "Use the MetaEuk genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--metaeuk"
          },
          "doc": "Purpose: Select BUSCO's MetaEuk predictor for a eukaryotic genome assessment.\nValue: A switch with no following value.\nIf omitted: A eukaryotic genome normally uses Miniprot.\nConditions: The selected domain and input mode determine the actual route. Eukaryotic transcriptome assessment already uses its MetaEuk route.\nExample: Enable --metaeuk.",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk"
          }
        },
        {
          "id": "metaeuk_parameters",
          "label": "MetaEuk first-pass settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--metaeuk_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass extra options through BUSCO's own parameter parser for the first MetaEuk pass.\nValue: One string of accepted -name=value or --name=value assignments separated by spaces. Include literal double quotes around the whole string in this field. BUSCO strips those quotes after its option parser receives the value.\nIf omitted: The first pass uses its BUSCO and lineage settings.\nConditions: Select a mode that uses MetaEuk. BUSCO splits on a space followed by a hyphen. An unsupported name can be ignored with a warning.\nExample: \"-s=5.7\" (including the quotes)",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk_parameters"
          }
        },
        {
          "id": "metaeuk_rerun_parameters",
          "label": "MetaEuk second-pass settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--metaeuk_rerun_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass extra options through BUSCO's own parameter parser for the second MetaEuk pass.\nValue: One string of accepted -name=value or --name=value assignments separated by spaces. Include literal double quotes around the whole string in this field. BUSCO strips those quotes after its option parser receives the value.\nIf omitted: The second pass uses its BUSCO and lineage settings.\nConditions: Select a mode that uses MetaEuk. BUSCO splits on a space followed by a hyphen. An unsupported name can be ignored with a warning.\nExample: \"-s=7.5\" (including the quotes)",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk_rerun_parameters"
          }
        },
        {
          "id": "miniprot",
          "label": "Select the Miniprot genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--miniprot"
          },
          "doc": "Purpose: Request the Miniprot mapping route for a compatible genome and lineage.\nValue: A switch with no following value.\nIf omitted: Eukaryotic genomes already default to Miniprot. Other selected domains can have a different default.\nConditions: The release checks for a suitable protein reference when requested for a non-odb10 prokaryotic genome dataset. This switch does not select a protein-input mode.\nExample: Enable --miniprot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--miniprot"
          }
        },
        {
          "id": "evalue",
          "label": "BLAST search E-value cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--evalue"
          },
          "doc": "Purpose: Set the E-value cutoff on a BUSCO route that uses a BLAST search.\nValue: A numeric E-value, including a decimal or scientific notation.\nIf omitted: The built-in cutoff for applicable searches is 0.001.\nConditions: It applies to search routes such as the AUGUSTUS genome route. The proteins route does not use a BLAST candidate search.\nExample: 0.0001",
          "taffish:cli": {
            "origin": "local",
            "long": "--evalue",
            "short": "-e"
          }
        },
        {
          "id": "limit",
          "label": "Candidate regions examined per marker",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--limit"
          },
          "doc": "Purpose: Control how many candidate regions a BUSCO BLAST search considers for one marker.\nValue: An integer candidate-region count.\nIf omitted: The built-in setting on applicable routes is 3.\nConditions: Use a BLAST-based route. The source includes a 1–20 limit checker, but the public parser accepts integers without enforcing that range itself.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--limit"
          }
        },
        {
          "id": "skip_bbtools",
          "label": "Skip assembly statistics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--skip_bbtools"
          },
          "doc": "Purpose: Omit the BBTools assembly-statistics step of a genome assessment.\nValue: A switch with no following value.\nIf omitted: Genome runs normally request the assembly statistics.\nConditions: N50 and scaffold-composition outputs depend on running this step. When enabled, this packaged BUSCO accepts a nonempty BUSCO_BBTOOLS_MEMORY value in its process environment, such as 512m, to set the memory for assembly statistics. The marker-completeness denominator is independent of that setting.\nExample: Enable --skip_bbtools.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip_bbtools"
          }
        },
        {
          "id": "contig_break",
          "label": "Contiguous N threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--contig_break"
          },
          "doc": "Purpose: Set the run of ambiguous N bases that the assembly-statistics stage treats as a contig break.\nValue: An integer number of consecutive N bases.\nIf omitted: The built-in threshold is 10.\nConditions: Applies when the genome statistics step runs. It changes the assembly statistics, not the denominator of the BUSCO marker percentages.\nExample: 10",
          "taffish:cli": {
            "origin": "local",
            "long": "--contig_break"
          }
        },
        {
          "id": "scaffold_composition",
          "label": "Write per-scaffold base composition",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--scaffold_composition"
          },
          "doc": "Purpose: Request per-scaffold A, C, G, T and N content from the genome statistics stage.\nValue: A switch with no following value.\nIf omitted: BUSCO does not request the per-scaffold composition table.\nConditions: The statistics step must run. Inspect run_<lineage>/bbtools_output/scaffold_composition.txt.\nExample: Enable --scaffold_composition.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scaffold_composition"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "BUSCO summaries and marker tables under the CWL work directory",
          "doc": "Collect the named reports for the ordinary single-level run location. Other output locations remain accessible through the run directory.",
          "outputBinding": {
            "glob": [
              "*/short_summary.*.json",
              "*/short_summary.*.txt",
              "*/run_*/full_table.tsv",
              "*/run_*/missing_busco_list.tsv"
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
          "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Configuration, program or child-process failures may appear in the console streams and detailed run log."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Results written to other paths, other nesting depths, cache updates and intermediate files require direct inspection. Standard error remains in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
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
                "input": "config"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "genome",
            "label": "Assess assembled genomic DNA with local reference data",
            "doc": "Use assembled genomic DNA in one FASTA file. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "config"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use assembled genomic DNA in one FASTA file. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "assembly-statistics",
                "doc": "Write a per-scaffold composition table while collecting assembly metrics.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "scaffold_composition"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "contig_break"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "cpu"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "augustus",
                "doc": "Use an installed plant species model and the longer AUGUSTUS training route on a compatible eukaryotic lineage.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "augustus"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "augustus_species"
                    },
                    "value": "arabidopsis"
                  },
                  {
                    "ref": {
                      "input": "augustus_parameters"
                    },
                    "value": "\"--genemodel=complete\""
                  },
                  {
                    "ref": {
                      "input": "long"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "evalue"
                    },
                    "value": 0.0001
                  },
                  {
                    "ref": {
                      "input": "limit"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "metaeuk",
                "doc": "Select BUSCO's MetaEuk route and give its two passes separate parameter strings.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "metaeuk"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "metaeuk_parameters"
                    },
                    "value": "\"-s=5.7\""
                  },
                  {
                    "ref": {
                      "input": "metaeuk_rerun_parameters"
                    },
                    "value": "\"-s=7.5\""
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "mapping",
                "doc": "Use the Miniprot route with a compatible eukaryotic genome lineage and skip assembly statistics.",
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
                      "location": "assemblies/plant.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "miniprot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_bbtools"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "geno"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Geno"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/runtime-cases-02/cases.json",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/busco_tools/bbtools.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
            ]
          },
          {
            "key": "transcriptome",
            "label": "Assess assembled transcript DNA with local reference data",
            "doc": "Use assembled transcript DNA in one FASTA file. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "config"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use assembled transcript DNA in one FASTA file. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "location": "transcripts/plant_transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "Write the summaries under results/plant_check, then archive selected intermediates. The parent must be writable.",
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
                      "location": "transcripts/plant_transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_check"
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tar"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "resume",
                "doc": "Resume compatible partial output in the existing plant_resume run directory.",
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
                      "location": "transcripts/plant_transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_resume"
                  },
                  {
                    "ref": {
                      "input": "restart"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-transcriptome",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "trans"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Trans"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "proteins",
            "label": "Assess amino acid sequences from an annotated gene set with local reference data",
            "doc": "Use amino acid sequences from an annotated gene set in one FASTA file. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "config"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use amino acid sequences from an annotated gene set in one FASTA file. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "offline",
                "doc": "Use the prepared local resources and disable run-statistics reporting.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "download_path"
                    },
                    "value": "busco_downloads"
                  }
                ]
              },
              {
                "key": "replace",
                "doc": "Start over in the disposable plant_scratch run directory. BUSCO recursively removes existing contents.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_scratch"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Read a BUSCO INI and pass explicit protein input, lineage and mode. The named file supplies any additional settings.",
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
                      "location": "proteins/plant_proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings/assessment.ini"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-proteins",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteomes"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Configuration, program or child-process failures may appear in the console streams and detailed run log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "summaries",
            "label": "Read complete, single-copy, duplicated, fragmented and missing markers",
            "doc": "Open run_<lineage>/short_summary.json or short_summary.txt. The run directory also receives short_summary.specific.<lineage>.<run>.json and .txt. In JSON, results.n_markers counts markers in the selected lineage cutoff table. Complete counts single-copy and duplicated marker groups. Each displayed percentage is calculated from the group count and n_markers and rounded to one decimal. One duplicated group can have several hit rows. Compare the input, lineage name and creation date before comparing runs. For a Miniprot genome result, internal_stop_codon_percent uses complete marker groups as its denominator. A duplicated group contributes once if any visited copy has an internal stop. When present, avg_identity is a rounded fraction from the alignments visited by this release. Inspection of a duplicated group stops at the first flagged copy, so later copies may be absent from that mean. Use the results object in short_summary.json for these additional values.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
            ]
          },
          {
            "key": "markers",
            "label": "Check individual marker calls",
            "doc": "Read run_<lineage>/full_table.tsv for each marker's status and any associated hits. Use missing_busco_list.tsv in the same directory to identify missing marker IDs. The summary denominator counts markers rather than input sequences, assembly bases or rows in the full table.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "run-files",
            "label": "Review the run log and conditional outputs",
            "doc": "With a simple run name, inspect <out_path>/<out>/logs/busco.log, the original FASTA and any supplied INI file. For a nested run name, the diagnostic log still uses that full <out_path>/<out>/logs path, even when the initial assessment directory is elsewhere. The run directory can also contain busco_sequences, predictor intermediates and conditional assembly statistics. Automatic selection may emit both generic and specific summaries. BUSCO checks existing output before validating the input file. Force can remove an old run even when the new input is missing.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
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
      "id": "#assess-batch",
      "class": "CommandLineTool",
      "label": "Assess a directory of FASTA files by lineage name or automatic selection",
      "doc": "BUSCO takes each nonhidden entry directly under the input directory as one sample. Supply a flat collection of FASTA files of one mode. Use a lineage name or choose automatic placement with the required reference resources. For a staged lineage directory choose the local-lineage form.",
      "baseCommand": [
        "taf-busco",
        "busco"
      ],
      "inputs": [
        {
          "id": "config",
          "label": "BUSCO configuration file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a BUSCO INI file before applying the supplied run options.\nValue: A readable file with a [busco_run] section and optional tool sections.\nIf omitted: A readable BUSCO_CONFIG_FILE selects the configuration. If unset or empty, the packaged program checks /usr/local/share/busco/config.ini. That file is absent in the fixed image, so built-in settings apply. A nonempty unreadable environment path also selects the built-in settings.\nConditions: Paths named inside the file must be visible in the container. A staged INI file does not stage those additional paths.\nExample: settings/assessment.ini",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "input",
          "label": "Batch of FASTA inputs",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the independent FASTA files to assess.\nValue: A directory with one FASTA file per sample, all in the selected mode.\nIf omitted: The analysis requires an input either on the command line or in the configuration file.\nConditions: Keep subdirectories and unrelated files outside this directory. The batch enumerator skips dot-prefixed names and does not filter by extension.\nExample: plant_batch",
          "taffish:cli": {
            "origin": "local",
            "long": "--in",
            "short": "-i"
          }
        },
        {
          "id": "mode",
          "label": "Sequence type and assessment mode",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "genome",
                "geno",
                "genomes",
                "Genome",
                "Genomes",
                "Geno",
                "transcriptome",
                "tran",
                "transcriptomes",
                "trans",
                "Transcriptome",
                "Transcriptomes",
                "Tran",
                "Trans",
                "proteins",
                "prot",
                "protein",
                "Proteins",
                "Protein",
                "Prot",
                "proteome",
                "proteomes",
                "Proteome",
                "Proteomes"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--mode"
          },
          "doc": "Purpose: Choose genomic DNA assembly, assembled transcripts or a protein gene set.\nValue: The canonical values are genome, transcriptome and proteins. The alternatives listed are the exact case-sensitive synonyms accepted by this release.\nIf omitted: An effective mode is mandatory through the command line or configuration.\nConditions: Use the same sequence type throughout a batch. Protein mode expects translated amino acid sequences.\nExample: proteins",
          "taffish:cli": {
            "origin": "local",
            "long": "--mode",
            "short": "-m"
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
            "position": 4,
            "prefix": "--lineage_dataset",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the reference marker set and the denominator used in the completeness summary.\nValue: A BUSCO lineage name such as eukaryota_odb12.2. A bare name is expanded using the configured dataset release.\nIf omitted: With no effective lineage setting BUSCO automatically selects a dataset.\nConditions: An explicit lineage overrides all automatic-lineage flags. In offline mode the chosen data and any additional resources must exist. A local path with a release suffix avoids implicit renaming.\nExample: eukaryota_odb12.2",
          "taffish:cli": {
            "origin": "local",
            "long": "--lineage_dataset",
            "short": "-l"
          }
        },
        {
          "id": "auto",
          "label": "Select a lineage automatically",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--auto-lineage"
          },
          "doc": "Purpose: Use the general placement search to select the reference lineage.\nValue: A switch with no argument.\nIf omitted: Without any effective lineage, general auto-lineage is already selected.\nConditions: An explicit lineage takes priority. Selecting both restricted searches restores the general search. Offline placement requires its reference files and lineages.\nExample: Enable --auto-lineage.",
          "taffish:cli": {
            "origin": "local",
            "long": "--auto-lineage"
          }
        },
        {
          "id": "auto_euk",
          "label": "Search eukaryotic lineages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--auto-lineage-euk"
          },
          "doc": "Purpose: Use the eukaryotic tree to select the reference lineage.\nValue: A switch with no argument.\nIf omitted: Without any effective lineage, general auto-lineage is already selected.\nConditions: An explicit lineage takes priority. Selecting both restricted searches restores the general search. Offline placement requires its reference files and lineages.\nExample: Enable --auto-lineage-euk.",
          "taffish:cli": {
            "origin": "local",
            "long": "--auto-lineage-euk"
          }
        },
        {
          "id": "auto_prok",
          "label": "Search prokaryotic lineages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--auto-lineage-prok"
          },
          "doc": "Purpose: Use the non-eukaryotic trees to select the reference lineage.\nValue: A switch with no argument.\nIf omitted: Without any effective lineage, general auto-lineage is already selected.\nConditions: An explicit lineage takes priority. Selecting both restricted searches restores the general search. Offline placement requires its reference files and lineages.\nExample: Enable --auto-lineage-prok.",
          "taffish:cli": {
            "origin": "local",
            "long": "--auto-lineage-prok"
          }
        },
        {
          "id": "out",
          "label": "Run name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the results directory and the top-level summary copies.\nValue: A short directory name, usually without a slash.\nIf omitted: With no name in the configuration, BUSCO uses BUSCO_ followed by the input basename, including its extension.\nConditions: Use a simple name to keep outputs and logs together under --out_path. BUSCO strips leading and trailing slashes. If an interior slash remains, the initial run directory uses that path, while the final log and batch paths also include --out_path. Existing directories require an explicit reuse decision.\nExample: plant_check",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-o"
          }
        },
        {
          "id": "out_path",
          "label": "Parent of the results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "--out_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where BUSCO creates the named run directory.\nValue: A path writable from inside the container.\nIf omitted: The built-in parent is the working directory.\nConditions: Use a simple --out name. To retrieve results outside the CWL work directory, make the destination visible to the wrapper and inspect it directly.\nExample: results",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_path"
          }
        },
        {
          "id": "cpu",
          "label": "CPU count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--cpu"
          },
          "doc": "Purpose: Pass the thread or core count to the selected analysis components.\nValue: An integer number of cores.\nIf omitted: The built-in value is 1.\nConditions: Match the available allocation. Different analysis stages may use different amounts of CPU.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu",
            "short": "-c"
          }
        },
        {
          "id": "datasets_version",
          "label": "OrthoDB dataset release",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--datasets_version",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset release used to expand an unversioned lineage name or select automatic reference datasets.\nValue: A release name such as odb12.2, odb12 or odb10.\nIf omitted: BUSCO 6.1.0 uses odb12.2 unless the configuration or explicit lineage supplies another release.\nConditions: An explicit _odb suffix with an integer or decimal version sets the lineage's own release and takes precedence. A bare name inherits the configured release. This version rejects explicitly selected lineage releases earlier than odb10.\nExample: odb12.2",
          "taffish:cli": {
            "origin": "local",
            "long": "--datasets_version"
          }
        },
        {
          "id": "download_path",
          "label": "Local BUSCO resource cache",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--download_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Locate the lineage, placement and information subdirectories used by BUSCO.\nValue: A path as seen from inside the container. A named cached dataset belongs under its lineages subdirectory.\nIf omitted: BUSCO uses busco_downloads below its working directory unless the configuration overrides it.\nConditions: A new cache needs a writable parent. A local lineage directory can be named directly. Automatic selection needs the relevant placement and reference resources as well.\nExample: busco_downloads",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_path"
          }
        },
        {
          "id": "download_base_url",
          "label": "BUSCO resource server",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--download_base_url",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Look up version metadata and resources at a chosen BUSCO-compatible mirror.\nValue: A base URL for a mirror serving file_versions.tsv and the category layout.\nIf omitted: BUSCO uses its configured server, with https://busco-data.ezlab.org/v5/data/ as its built-in value.\nConditions: The normal online analysis may refresh the cache. For a disconnected assessment use local resources and --offline.\nExample: https://busco-data.ezlab.org/v5/data/",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_base_url"
          }
        },
        {
          "id": "offline",
          "label": "Use locally available assessment resources",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--offline"
          },
          "doc": "Purpose: Read assessment lineages and placement data from local paths or the cache.\nValue: A switch with no following value.\nIf omitted: An assessment normally consults the resource server.\nConditions: Prepare all resources for the selected mode. Anonymous run reporting has its own switch, --opt-out-run-stats.\nExample: Enable --offline.",
          "taffish:cli": {
            "origin": "local",
            "long": "--offline"
          }
        },
        {
          "id": "opt_out",
          "label": "Opt out of anonymous run reporting",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--opt-out-run-stats"
          },
          "doc": "Purpose: Skip the assessment's final run-statistics collection and HTTP submission.\nValue: A switch with no following value.\nIf omitted: BUSCO normally attempts to collect and post run statistics, including after some failures.\nConditions: This option does not select offline dataset loading. Set --offline separately for an assessment using only local resources.\nExample: Enable --opt-out-run-stats.",
          "taffish:cli": {
            "origin": "local",
            "long": "--opt-out-run-stats"
          }
        },
        {
          "id": "force",
          "label": "Replace a previous results directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--force"
          },
          "doc": "Purpose: Recursively remove an existing run directory before starting a fresh run.\nValue: A switch with no following value.\nIf omitted: BUSCO normally rejects an existing run unless restart is selected.\nConditions: Confirm the resolved output path. Force takes priority when restart is also present. An input error can occur after the old output has been removed.\nExample: Enable --force.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          }
        },
        {
          "id": "restart",
          "label": "Resume a previous run",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--restart"
          },
          "doc": "Purpose: Reuse the existing run directory and available intermediate files.\nValue: A switch with no following value.\nIf omitted: A normal new run expects a fresh output directory.\nConditions: Use the same run identity and compatible inputs. If the directory is absent, BUSCO warns and turns restart off. Force takes priority if both are enabled.\nExample: Enable --restart.",
          "taffish:cli": {
            "origin": "local",
            "long": "--restart",
            "short": "-r"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce console logging",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress subsequent INFO messages on stdout.\nValue: A switch with no following value.\nIf omitted: The program reports progress on its console streams.\nConditions: Inspect logs/busco.log for the detailed record when available.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "tar",
          "label": "Archive selected intermediate directories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--tar"
          },
          "doc": "Purpose: Compress the selected sequence, HMMER and applicable predictor output directories after the run.\nValue: A switch with no following value.\nIf omitted: These directories ordinarily remain unpacked.\nConditions: Use the archives when inspecting compressed intermediates. The short summaries and marker table have their own locations.\nExample: Enable --tar.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tar"
          }
        },
        {
          "id": "augustus",
          "label": "Use the AUGUSTUS genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--augustus"
          },
          "doc": "Purpose: Select BUSCO's AUGUSTUS route for a eukaryotic genome assessment.\nValue: A switch with no following value.\nIf omitted: With no predictor selection BUSCO uses Miniprot for a eukaryotic genome.\nConditions: AUGUSTUS parameters or a species value also select this route. When AUGUSTUS and MetaEuk are both set in a eukaryotic genome run, AUGUSTUS takes priority.\nExample: Enable --augustus.",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus"
          }
        },
        {
          "id": "augustus_species",
          "label": "AUGUSTUS species model",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--augustus_species",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the model BUSCO provides to its AUGUSTUS prediction stage.\nValue: One installed AUGUSTUS species identifier.\nIf omitted: On the AUGUSTUS route the lineage configuration can supply the species.\nConditions: A nonempty species explicitly selects the AUGUSTUS route for eukaryotic genome input. The corresponding model must be available.\nExample: arabidopsis",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus_species"
          }
        },
        {
          "id": "augustus_parameters",
          "label": "Additional BUSCO-managed AUGUSTUS settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--augustus_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a single settings string through BUSCO's own AUGUSTUS parameter parser.\nValue: One string of accepted --name=value entries separated by spaces. Enclose the whole setting in literal double quotes in the field so argparse accepts the separate dash-leading value. BUSCO strips the outer quote characters.\nIf omitted: BUSCO supplies its configured values without an extra settings string.\nConditions: The release parser splits on a space followed by two hyphens. Multiple comma-separated assignments illustrated in the CLI help do not pass this parser. A nonempty string selects the AUGUSTUS route.\nExample: \"--genemodel=complete\" (include the two quote characters in the field)",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus_parameters"
          }
        },
        {
          "id": "long",
          "label": "Use extended AUGUSTUS training",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--long"
          },
          "doc": "Purpose: Run the longer optimization step of the BUSCO AUGUSTUS retraining route.\nValue: A switch with no following value.\nIf omitted: Extended optimization is disabled.\nConditions: This setting applies to an AUGUSTUS genome assessment. Selecting --long alone does not select the predictor.\nExample: Enable --long.",
          "taffish:cli": {
            "origin": "local",
            "long": "--long"
          }
        },
        {
          "id": "metaeuk",
          "label": "Use the MetaEuk genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--metaeuk"
          },
          "doc": "Purpose: Select BUSCO's MetaEuk predictor for a eukaryotic genome assessment.\nValue: A switch with no following value.\nIf omitted: A eukaryotic genome normally uses Miniprot.\nConditions: The selected domain and input mode determine the actual route. Eukaryotic transcriptome assessment already uses its MetaEuk route.\nExample: Enable --metaeuk.",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk"
          }
        },
        {
          "id": "metaeuk_parameters",
          "label": "MetaEuk first-pass settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--metaeuk_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass extra options through BUSCO's own parameter parser for the first MetaEuk pass.\nValue: One string of accepted -name=value or --name=value assignments separated by spaces. Include literal double quotes around the whole string in this field. BUSCO strips those quotes after its option parser receives the value.\nIf omitted: The first pass uses its BUSCO and lineage settings.\nConditions: Select a mode that uses MetaEuk. BUSCO splits on a space followed by a hyphen. An unsupported name can be ignored with a warning.\nExample: \"-s=5.7\" (including the quotes)",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk_parameters"
          }
        },
        {
          "id": "metaeuk_rerun_parameters",
          "label": "MetaEuk second-pass settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--metaeuk_rerun_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass extra options through BUSCO's own parameter parser for the second MetaEuk pass.\nValue: One string of accepted -name=value or --name=value assignments separated by spaces. Include literal double quotes around the whole string in this field. BUSCO strips those quotes after its option parser receives the value.\nIf omitted: The second pass uses its BUSCO and lineage settings.\nConditions: Select a mode that uses MetaEuk. BUSCO splits on a space followed by a hyphen. An unsupported name can be ignored with a warning.\nExample: \"-s=7.5\" (including the quotes)",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk_rerun_parameters"
          }
        },
        {
          "id": "miniprot",
          "label": "Select the Miniprot genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--miniprot"
          },
          "doc": "Purpose: Request the Miniprot mapping route for a compatible genome and lineage.\nValue: A switch with no following value.\nIf omitted: Eukaryotic genomes already default to Miniprot. Other selected domains can have a different default.\nConditions: The release checks for a suitable protein reference when requested for a non-odb10 prokaryotic genome dataset. This switch does not select a protein-input mode.\nExample: Enable --miniprot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--miniprot"
          }
        },
        {
          "id": "evalue",
          "label": "BLAST search E-value cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--evalue"
          },
          "doc": "Purpose: Set the E-value cutoff on a BUSCO route that uses a BLAST search.\nValue: A numeric E-value, including a decimal or scientific notation.\nIf omitted: The built-in cutoff for applicable searches is 0.001.\nConditions: It applies to search routes such as the AUGUSTUS genome route. The proteins route does not use a BLAST candidate search.\nExample: 0.0001",
          "taffish:cli": {
            "origin": "local",
            "long": "--evalue",
            "short": "-e"
          }
        },
        {
          "id": "limit",
          "label": "Candidate regions examined per marker",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--limit"
          },
          "doc": "Purpose: Control how many candidate regions a BUSCO BLAST search considers for one marker.\nValue: An integer candidate-region count.\nIf omitted: The built-in setting on applicable routes is 3.\nConditions: Use a BLAST-based route. The source includes a 1–20 limit checker, but the public parser accepts integers without enforcing that range itself.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--limit"
          }
        },
        {
          "id": "skip_bbtools",
          "label": "Skip assembly statistics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--skip_bbtools"
          },
          "doc": "Purpose: Omit the BBTools assembly-statistics step of a genome assessment.\nValue: A switch with no following value.\nIf omitted: Genome runs normally request the assembly statistics.\nConditions: N50 and scaffold-composition outputs depend on running this step. When enabled, this packaged BUSCO accepts a nonempty BUSCO_BBTOOLS_MEMORY value in its process environment, such as 512m, to set the memory for assembly statistics. The marker-completeness denominator is independent of that setting.\nExample: Enable --skip_bbtools.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip_bbtools"
          }
        },
        {
          "id": "contig_break",
          "label": "Contiguous N threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--contig_break"
          },
          "doc": "Purpose: Set the run of ambiguous N bases that the assembly-statistics stage treats as a contig break.\nValue: An integer number of consecutive N bases.\nIf omitted: The built-in threshold is 10.\nConditions: Applies when the genome statistics step runs. It changes the assembly statistics, not the denominator of the BUSCO marker percentages.\nExample: 10",
          "taffish:cli": {
            "origin": "local",
            "long": "--contig_break"
          }
        },
        {
          "id": "scaffold_composition",
          "label": "Write per-scaffold base composition",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--scaffold_composition"
          },
          "doc": "Purpose: Request per-scaffold A, C, G, T and N content from the genome statistics stage.\nValue: A switch with no following value.\nIf omitted: BUSCO does not request the per-scaffold composition table.\nConditions: The statistics step must run. Inspect run_<lineage>/bbtools_output/scaffold_composition.txt.\nExample: Enable --scaffold_composition.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scaffold_composition"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "BUSCO summaries and marker tables under the CWL work directory",
          "doc": "Collect the named reports for the ordinary single-level run location. Other output locations remain accessible through the run directory.",
          "outputBinding": {
            "glob": [
              "*/batch_summary.txt",
              "*/*/short_summary.*.json",
              "*/*/short_summary.*.txt",
              "*/*/run_*/full_table.tsv",
              "*/*/run_*/missing_busco_list.tsv"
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
          "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Configuration, program or child-process failures may appear in the console streams and detailed run log."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Results written to other paths, other nesting depths, cache updates and intermediate files require direct inspection. Standard error remains in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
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
                "input": "config"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "auto"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "genome",
            "label": "Assess assembled genomic DNA files in a batch with a named lineage",
            "doc": "Use assembled genomic DNA in a flat input directory. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "config"
              },
              {
                "input": "auto"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use assembled genomic DNA in a flat input directory. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  }
                ]
              },
              {
                "key": "assembly-statistics",
                "doc": "Write a per-scaffold composition table while collecting assembly metrics.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "scaffold_composition"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "contig_break"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "cpu"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "augustus",
                "doc": "Use an installed plant species model and the longer AUGUSTUS training route on a compatible eukaryotic lineage.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "augustus"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "augustus_species"
                    },
                    "value": "arabidopsis"
                  },
                  {
                    "ref": {
                      "input": "augustus_parameters"
                    },
                    "value": "\"--genemodel=complete\""
                  },
                  {
                    "ref": {
                      "input": "long"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "evalue"
                    },
                    "value": 0.0001
                  },
                  {
                    "ref": {
                      "input": "limit"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "metaeuk",
                "doc": "Select BUSCO's MetaEuk route and give its two passes separate parameter strings.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "metaeuk"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "metaeuk_parameters"
                    },
                    "value": "\"-s=5.7\""
                  },
                  {
                    "ref": {
                      "input": "metaeuk_rerun_parameters"
                    },
                    "value": "\"-s=7.5\""
                  }
                ]
              },
              {
                "key": "mapping",
                "doc": "Use the Miniprot route with a compatible eukaryotic genome lineage and skip assembly statistics.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "miniprot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_bbtools"
                    },
                    "value": true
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "geno"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Geno"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files",
              "batch-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/runtime-cases-02/cases.json",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/busco_tools/bbtools.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
            ]
          },
          {
            "key": "automatic-genome",
            "label": "Select a lineage for assembled genomic DNA",
            "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              },
              {
                "input": "config"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "auto"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "implicit",
                "doc": "A configuration without any lineage or placement flags selects general auto-lineage by default.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  }
                ]
              },
              {
                "key": "eukaryotes",
                "doc": "Restrict placement for plant data to the eukaryotic tree; the chosen reference and placement files must be available.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "auto_euk"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "prokaryotes",
                "doc": "Use a bacterial assembly and restrict placement to the prokaryotic search. Supply the matching domain resources.",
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
                      "class": "Directory",
                      "location": "bacterial_genomes"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "auto_prok"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-automatic-genome",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "geno"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Geno"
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
                          "input": "lineage"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files",
              "batch-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "transcriptome",
            "label": "Assess assembled transcript DNA files in a batch with a named lineage",
            "doc": "Use assembled transcript DNA in a flat input directory. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "config"
              },
              {
                "input": "auto"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use assembled transcript DNA in a flat input directory. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "class": "Directory",
                      "location": "plant_transcriptome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "Write the summaries under results/plant_check, then archive selected intermediates. The parent must be writable.",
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
                      "class": "Directory",
                      "location": "plant_transcriptome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_check"
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tar"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "resume",
                "doc": "Resume compatible partial output in the existing plant_resume run directory.",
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
                      "class": "Directory",
                      "location": "plant_transcriptome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_resume"
                  },
                  {
                    "ref": {
                      "input": "restart"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-transcriptome",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "trans"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Trans"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files",
              "batch-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "automatic-transcriptome",
            "label": "Select a lineage for assembled transcript DNA",
            "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              },
              {
                "input": "config"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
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
                      "class": "Directory",
                      "location": "plant_transcriptome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "auto"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "implicit",
                "doc": "A configuration without any lineage or placement flags selects general auto-lineage by default.",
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
                      "class": "Directory",
                      "location": "plant_transcriptome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  }
                ]
              },
              {
                "key": "eukaryotes",
                "doc": "Restrict placement for plant data to the eukaryotic tree; the chosen reference and placement files must be available.",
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
                      "class": "Directory",
                      "location": "plant_transcriptome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "auto_euk"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-automatic-transcriptome",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "trans"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Trans"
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
                          "input": "lineage"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files",
              "batch-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "proteins",
            "label": "Assess amino acid sequences from an annotated gene set files in a batch with a named lineage",
            "doc": "Use amino acid sequences from an annotated gene set in a flat input directory. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "config"
              },
              {
                "input": "auto"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use amino acid sequences from an annotated gene set in a flat input directory. Supply the lineage name. Prepare a matching local cache for offline use or make the dataset server available. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  }
                ]
              },
              {
                "key": "offline",
                "doc": "Use the prepared local resources and disable run-statistics reporting.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "download_path"
                    },
                    "value": "busco_downloads"
                  }
                ]
              },
              {
                "key": "replace",
                "doc": "Start over in the disposable plant_scratch run directory. BUSCO recursively removes existing contents.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_scratch"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Read a BUSCO INI and pass explicit protein input, lineage and mode. The named file supplies any additional settings.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota_odb12.2"
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings/assessment.ini"
                    }
                  }
                ]
              },
              {
                "key": "versioned-cache",
                "doc": "Select legacy odb12 explicitly for the bare name eukaryota. This resolves eukaryota_odb12. The current default would select eukaryota_odb12.2.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": "eukaryota"
                  },
                  {
                    "ref": {
                      "input": "datasets_version"
                    },
                    "value": "odb12"
                  },
                  {
                    "ref": {
                      "input": "download_base_url"
                    },
                    "value": "https://busco-data.ezlab.org/v5/data/"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-proteins",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteomes"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files",
              "batch-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "automatic-proteins",
            "label": "Select a lineage for amino acid sequences from an annotated gene set",
            "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              },
              {
                "input": "config"
              },
              {
                "input": "auto_euk"
              },
              {
                "input": "auto_prok"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "auto"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Leave the lineage unspecified in the command and configuration. Supply the input and mode. BUSCO compares reference groups and may produce generic and specific summaries. Check the selected dataset before interpreting n_markers.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "auto"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "implicit",
                "doc": "A configuration without any lineage or placement flags selects general auto-lineage by default.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  }
                ]
              },
              {
                "key": "eukaryotes",
                "doc": "Restrict placement for plant data to the eukaryotic tree; the chosen reference and placement files must be available.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "auto_euk"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-automatic-proteins",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteomes"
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
                          "input": "lineage"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files",
              "batch-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Configuration, program or child-process failures may appear in the console streams and detailed run log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "summaries",
            "label": "Read complete, single-copy, duplicated, fragmented and missing markers",
            "doc": "Open run_<lineage>/short_summary.json or short_summary.txt. The run directory also receives short_summary.specific.<lineage>.<run>.json and .txt. In JSON, results.n_markers counts markers in the selected lineage cutoff table. Complete counts single-copy and duplicated marker groups. Each displayed percentage is calculated from the group count and n_markers and rounded to one decimal. One duplicated group can have several hit rows. Compare the input, lineage name and creation date before comparing runs. For a Miniprot genome result, internal_stop_codon_percent uses complete marker groups as its denominator. A duplicated group contributes once if any visited copy has an internal stop. When present, avg_identity is a rounded fraction from the alignments visited by this release. Inspection of a duplicated group stops at the first flagged copy, so later copies may be absent from that mean. Use the results object in short_summary.json for these additional values.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
            ]
          },
          {
            "key": "markers",
            "label": "Check individual marker calls",
            "doc": "Read run_<lineage>/full_table.tsv for each marker's status and any associated hits. Use missing_busco_list.tsv in the same directory to identify missing marker IDs. The summary denominator counts markers rather than input sequences, assembly bases or rows in the full table.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "run-files",
            "label": "Review the run log and conditional outputs",
            "doc": "With a simple run name, inspect <out_path>/<out>/logs/busco.log, the original FASTA and any supplied INI file. For a nested run name, the diagnostic log still uses that full <out_path>/<out>/logs path, even when the initial assessment directory is elsewhere. The run directory can also contain busco_sequences, predictor intermediates and conditional assembly statistics. Automatic selection may emit both generic and specific summaries. BUSCO checks existing output before validating the input file. Force can remove an old run even when the new input is missing.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "batch-table",
            "label": "Compare the files in a batch",
            "doc": "Open <out_path>/<out>/batch_summary.txt and each <input-basename> subdirectory. Inspect that input's marker table and short summary to explain its row. Check for failed inputs as well as numeric rows.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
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
      "id": "#assess-batch-local",
      "class": "CommandLineTool",
      "label": "Assess a directory of FASTA files with a local lineage directory",
      "doc": "BUSCO takes each nonhidden entry directly under the input directory as one sample. Supply a flat collection of FASTA files of one mode. Select an unpacked lineage directory with dataset.cfg and the dataset resources.",
      "baseCommand": [
        "taf-busco",
        "busco"
      ],
      "inputs": [
        {
          "id": "config",
          "label": "BUSCO configuration file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a BUSCO INI file before applying the supplied run options.\nValue: A readable file with a [busco_run] section and optional tool sections.\nIf omitted: A readable BUSCO_CONFIG_FILE selects the configuration. If unset or empty, the packaged program checks /usr/local/share/busco/config.ini. That file is absent in the fixed image, so built-in settings apply. A nonempty unreadable environment path also selects the built-in settings.\nConditions: Paths named inside the file must be visible in the container. A staged INI file does not stage those additional paths.\nExample: settings/assessment.ini",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "input",
          "label": "Batch of FASTA inputs",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the independent FASTA files to assess.\nValue: A directory with one FASTA file per sample, all in the selected mode.\nIf omitted: The analysis requires an input either on the command line or in the configuration file.\nConditions: Keep subdirectories and unrelated files outside this directory. The batch enumerator skips dot-prefixed names and does not filter by extension.\nExample: plant_batch",
          "taffish:cli": {
            "origin": "local",
            "long": "--in",
            "short": "-i"
          }
        },
        {
          "id": "mode",
          "label": "Sequence type and assessment mode",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "genome",
                "geno",
                "genomes",
                "Genome",
                "Genomes",
                "Geno",
                "transcriptome",
                "tran",
                "transcriptomes",
                "trans",
                "Transcriptome",
                "Transcriptomes",
                "Tran",
                "Trans",
                "proteins",
                "prot",
                "protein",
                "Proteins",
                "Protein",
                "Prot",
                "proteome",
                "proteomes",
                "Proteome",
                "Proteomes"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--mode"
          },
          "doc": "Purpose: Choose genomic DNA assembly, assembled transcripts or a protein gene set.\nValue: The canonical values are genome, transcriptome and proteins. The alternatives listed are the exact case-sensitive synonyms accepted by this release.\nIf omitted: An effective mode is mandatory through the command line or configuration.\nConditions: Use the same sequence type throughout a batch. Protein mode expects translated amino acid sequences.\nExample: proteins",
          "taffish:cli": {
            "origin": "local",
            "long": "--mode",
            "short": "-m"
          }
        },
        {
          "id": "lineage",
          "label": "Unpacked lineage directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--lineage_dataset",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the reference marker set and the denominator used in the completeness summary.\nValue: A directory containing dataset.cfg and the lineage files. Preserve a name such as eukaryota_odb12.2.\nIf omitted: With no effective lineage setting BUSCO automatically selects a dataset.\nConditions: An explicit lineage overrides all automatic-lineage flags. In offline mode the chosen data and any additional resources must exist. A local path with a release suffix avoids implicit renaming.\nExample: lineages/eukaryota_odb12.2",
          "taffish:cli": {
            "origin": "local",
            "long": "--lineage_dataset",
            "short": "-l"
          }
        },
        {
          "id": "out",
          "label": "Run name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the results directory and the top-level summary copies.\nValue: A short directory name, usually without a slash.\nIf omitted: With no name in the configuration, BUSCO uses BUSCO_ followed by the input basename, including its extension.\nConditions: Use a simple name to keep outputs and logs together under --out_path. BUSCO strips leading and trailing slashes. If an interior slash remains, the initial run directory uses that path, while the final log and batch paths also include --out_path. Existing directories require an explicit reuse decision.\nExample: plant_check",
          "taffish:cli": {
            "origin": "local",
            "long": "--out",
            "short": "-o"
          }
        },
        {
          "id": "out_path",
          "label": "Parent of the results directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--out_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where BUSCO creates the named run directory.\nValue: A path writable from inside the container.\nIf omitted: The built-in parent is the working directory.\nConditions: Use a simple --out name. To retrieve results outside the CWL work directory, make the destination visible to the wrapper and inspect it directly.\nExample: results",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_path"
          }
        },
        {
          "id": "cpu",
          "label": "CPU count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--cpu"
          },
          "doc": "Purpose: Pass the thread or core count to the selected analysis components.\nValue: An integer number of cores.\nIf omitted: The built-in value is 1.\nConditions: Match the available allocation. Different analysis stages may use different amounts of CPU.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu",
            "short": "-c"
          }
        },
        {
          "id": "datasets_version",
          "label": "OrthoDB dataset release",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--datasets_version",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the dataset release used to expand an unversioned lineage name or select automatic reference datasets.\nValue: A release name such as odb12.2, odb12 or odb10.\nIf omitted: BUSCO 6.1.0 uses odb12.2 unless the configuration or explicit lineage supplies another release.\nConditions: An explicit _odb suffix with an integer or decimal version sets the lineage's own release and takes precedence. A bare name inherits the configured release. This version rejects explicitly selected lineage releases earlier than odb10.\nExample: odb12.2",
          "taffish:cli": {
            "origin": "local",
            "long": "--datasets_version"
          }
        },
        {
          "id": "download_path",
          "label": "Local BUSCO resource cache",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "--download_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Locate the lineage, placement and information subdirectories used by BUSCO.\nValue: A path as seen from inside the container. A named cached dataset belongs under its lineages subdirectory.\nIf omitted: BUSCO uses busco_downloads below its working directory unless the configuration overrides it.\nConditions: A new cache needs a writable parent. A local lineage directory can be named directly. Automatic selection needs the relevant placement and reference resources as well.\nExample: busco_downloads",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_path"
          }
        },
        {
          "id": "download_base_url",
          "label": "BUSCO resource server",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--download_base_url",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Look up version metadata and resources at a chosen BUSCO-compatible mirror.\nValue: A base URL for a mirror serving file_versions.tsv and the category layout.\nIf omitted: BUSCO uses its configured server, with https://busco-data.ezlab.org/v5/data/ as its built-in value.\nConditions: The normal online analysis may refresh the cache. For a disconnected assessment use local resources and --offline.\nExample: https://busco-data.ezlab.org/v5/data/",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_base_url"
          }
        },
        {
          "id": "offline",
          "label": "Use locally available assessment resources",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--offline"
          },
          "doc": "Purpose: Read assessment lineages and placement data from local paths or the cache.\nValue: A switch with no following value.\nIf omitted: An assessment normally consults the resource server.\nConditions: Prepare all resources for the selected mode. Anonymous run reporting has its own switch, --opt-out-run-stats.\nExample: Enable --offline.",
          "taffish:cli": {
            "origin": "local",
            "long": "--offline"
          }
        },
        {
          "id": "opt_out",
          "label": "Opt out of anonymous run reporting",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--opt-out-run-stats"
          },
          "doc": "Purpose: Skip the assessment's final run-statistics collection and HTTP submission.\nValue: A switch with no following value.\nIf omitted: BUSCO normally attempts to collect and post run statistics, including after some failures.\nConditions: This option does not select offline dataset loading. Set --offline separately for an assessment using only local resources.\nExample: Enable --opt-out-run-stats.",
          "taffish:cli": {
            "origin": "local",
            "long": "--opt-out-run-stats"
          }
        },
        {
          "id": "force",
          "label": "Replace a previous results directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--force"
          },
          "doc": "Purpose: Recursively remove an existing run directory before starting a fresh run.\nValue: A switch with no following value.\nIf omitted: BUSCO normally rejects an existing run unless restart is selected.\nConditions: Confirm the resolved output path. Force takes priority when restart is also present. An input error can occur after the old output has been removed.\nExample: Enable --force.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          }
        },
        {
          "id": "restart",
          "label": "Resume a previous run",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--restart"
          },
          "doc": "Purpose: Reuse the existing run directory and available intermediate files.\nValue: A switch with no following value.\nIf omitted: A normal new run expects a fresh output directory.\nConditions: Use the same run identity and compatible inputs. If the directory is absent, BUSCO warns and turns restart off. Force takes priority if both are enabled.\nExample: Enable --restart.",
          "taffish:cli": {
            "origin": "local",
            "long": "--restart",
            "short": "-r"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce console logging",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress subsequent INFO messages on stdout.\nValue: A switch with no following value.\nIf omitted: The program reports progress on its console streams.\nConditions: Inspect logs/busco.log for the detailed record when available.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "tar",
          "label": "Archive selected intermediate directories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--tar"
          },
          "doc": "Purpose: Compress the selected sequence, HMMER and applicable predictor output directories after the run.\nValue: A switch with no following value.\nIf omitted: These directories ordinarily remain unpacked.\nConditions: Use the archives when inspecting compressed intermediates. The short summaries and marker table have their own locations.\nExample: Enable --tar.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tar"
          }
        },
        {
          "id": "augustus",
          "label": "Use the AUGUSTUS genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--augustus"
          },
          "doc": "Purpose: Select BUSCO's AUGUSTUS route for a eukaryotic genome assessment.\nValue: A switch with no following value.\nIf omitted: With no predictor selection BUSCO uses Miniprot for a eukaryotic genome.\nConditions: AUGUSTUS parameters or a species value also select this route. When AUGUSTUS and MetaEuk are both set in a eukaryotic genome run, AUGUSTUS takes priority.\nExample: Enable --augustus.",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus"
          }
        },
        {
          "id": "augustus_species",
          "label": "AUGUSTUS species model",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--augustus_species",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the model BUSCO provides to its AUGUSTUS prediction stage.\nValue: One installed AUGUSTUS species identifier.\nIf omitted: On the AUGUSTUS route the lineage configuration can supply the species.\nConditions: A nonempty species explicitly selects the AUGUSTUS route for eukaryotic genome input. The corresponding model must be available.\nExample: arabidopsis",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus_species"
          }
        },
        {
          "id": "augustus_parameters",
          "label": "Additional BUSCO-managed AUGUSTUS settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--augustus_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a single settings string through BUSCO's own AUGUSTUS parameter parser.\nValue: One string of accepted --name=value entries separated by spaces. Enclose the whole setting in literal double quotes in the field so argparse accepts the separate dash-leading value. BUSCO strips the outer quote characters.\nIf omitted: BUSCO supplies its configured values without an extra settings string.\nConditions: The release parser splits on a space followed by two hyphens. Multiple comma-separated assignments illustrated in the CLI help do not pass this parser. A nonempty string selects the AUGUSTUS route.\nExample: \"--genemodel=complete\" (include the two quote characters in the field)",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus_parameters"
          }
        },
        {
          "id": "long",
          "label": "Use extended AUGUSTUS training",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--long"
          },
          "doc": "Purpose: Run the longer optimization step of the BUSCO AUGUSTUS retraining route.\nValue: A switch with no following value.\nIf omitted: Extended optimization is disabled.\nConditions: This setting applies to an AUGUSTUS genome assessment. Selecting --long alone does not select the predictor.\nExample: Enable --long.",
          "taffish:cli": {
            "origin": "local",
            "long": "--long"
          }
        },
        {
          "id": "metaeuk",
          "label": "Use the MetaEuk genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--metaeuk"
          },
          "doc": "Purpose: Select BUSCO's MetaEuk predictor for a eukaryotic genome assessment.\nValue: A switch with no following value.\nIf omitted: A eukaryotic genome normally uses Miniprot.\nConditions: The selected domain and input mode determine the actual route. Eukaryotic transcriptome assessment already uses its MetaEuk route.\nExample: Enable --metaeuk.",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk"
          }
        },
        {
          "id": "metaeuk_parameters",
          "label": "MetaEuk first-pass settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--metaeuk_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass extra options through BUSCO's own parameter parser for the first MetaEuk pass.\nValue: One string of accepted -name=value or --name=value assignments separated by spaces. Include literal double quotes around the whole string in this field. BUSCO strips those quotes after its option parser receives the value.\nIf omitted: The first pass uses its BUSCO and lineage settings.\nConditions: Select a mode that uses MetaEuk. BUSCO splits on a space followed by a hyphen. An unsupported name can be ignored with a warning.\nExample: \"-s=5.7\" (including the quotes)",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk_parameters"
          }
        },
        {
          "id": "metaeuk_rerun_parameters",
          "label": "MetaEuk second-pass settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--metaeuk_rerun_parameters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass extra options through BUSCO's own parameter parser for the second MetaEuk pass.\nValue: One string of accepted -name=value or --name=value assignments separated by spaces. Include literal double quotes around the whole string in this field. BUSCO strips those quotes after its option parser receives the value.\nIf omitted: The second pass uses its BUSCO and lineage settings.\nConditions: Select a mode that uses MetaEuk. BUSCO splits on a space followed by a hyphen. An unsupported name can be ignored with a warning.\nExample: \"-s=7.5\" (including the quotes)",
          "taffish:cli": {
            "origin": "local",
            "long": "--metaeuk_rerun_parameters"
          }
        },
        {
          "id": "miniprot",
          "label": "Select the Miniprot genome route",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--miniprot"
          },
          "doc": "Purpose: Request the Miniprot mapping route for a compatible genome and lineage.\nValue: A switch with no following value.\nIf omitted: Eukaryotic genomes already default to Miniprot. Other selected domains can have a different default.\nConditions: The release checks for a suitable protein reference when requested for a non-odb10 prokaryotic genome dataset. This switch does not select a protein-input mode.\nExample: Enable --miniprot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--miniprot"
          }
        },
        {
          "id": "evalue",
          "label": "BLAST search E-value cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--evalue"
          },
          "doc": "Purpose: Set the E-value cutoff on a BUSCO route that uses a BLAST search.\nValue: A numeric E-value, including a decimal or scientific notation.\nIf omitted: The built-in cutoff for applicable searches is 0.001.\nConditions: It applies to search routes such as the AUGUSTUS genome route. The proteins route does not use a BLAST candidate search.\nExample: 0.0001",
          "taffish:cli": {
            "origin": "local",
            "long": "--evalue",
            "short": "-e"
          }
        },
        {
          "id": "limit",
          "label": "Candidate regions examined per marker",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--limit"
          },
          "doc": "Purpose: Control how many candidate regions a BUSCO BLAST search considers for one marker.\nValue: An integer candidate-region count.\nIf omitted: The built-in setting on applicable routes is 3.\nConditions: Use a BLAST-based route. The source includes a 1–20 limit checker, but the public parser accepts integers without enforcing that range itself.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--limit"
          }
        },
        {
          "id": "skip_bbtools",
          "label": "Skip assembly statistics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--skip_bbtools"
          },
          "doc": "Purpose: Omit the BBTools assembly-statistics step of a genome assessment.\nValue: A switch with no following value.\nIf omitted: Genome runs normally request the assembly statistics.\nConditions: N50 and scaffold-composition outputs depend on running this step. When enabled, this packaged BUSCO accepts a nonempty BUSCO_BBTOOLS_MEMORY value in its process environment, such as 512m, to set the memory for assembly statistics. The marker-completeness denominator is independent of that setting.\nExample: Enable --skip_bbtools.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip_bbtools"
          }
        },
        {
          "id": "contig_break",
          "label": "Contiguous N threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--contig_break"
          },
          "doc": "Purpose: Set the run of ambiguous N bases that the assembly-statistics stage treats as a contig break.\nValue: An integer number of consecutive N bases.\nIf omitted: The built-in threshold is 10.\nConditions: Applies when the genome statistics step runs. It changes the assembly statistics, not the denominator of the BUSCO marker percentages.\nExample: 10",
          "taffish:cli": {
            "origin": "local",
            "long": "--contig_break"
          }
        },
        {
          "id": "scaffold_composition",
          "label": "Write per-scaffold base composition",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--scaffold_composition"
          },
          "doc": "Purpose: Request per-scaffold A, C, G, T and N content from the genome statistics stage.\nValue: A switch with no following value.\nIf omitted: BUSCO does not request the per-scaffold composition table.\nConditions: The statistics step must run. Inspect run_<lineage>/bbtools_output/scaffold_composition.txt.\nExample: Enable --scaffold_composition.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scaffold_composition"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "BUSCO summaries and marker tables under the CWL work directory",
          "doc": "Collect the named reports for the ordinary single-level run location. Other output locations remain accessible through the run directory.",
          "outputBinding": {
            "glob": [
              "*/batch_summary.txt",
              "*/*/short_summary.*.json",
              "*/*/short_summary.*.txt",
              "*/*/run_*/full_table.tsv",
              "*/*/run_*/missing_busco_list.tsv"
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
          "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Configuration, program or child-process failures may appear in the console streams and detailed run log."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Results written to other paths, other nesting depths, cache updates and intermediate files require direct inspection. Standard error remains in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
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
                "input": "config"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "genome",
            "label": "Assess assembled genomic DNA files in a batch with local reference data",
            "doc": "Use assembled genomic DNA in a flat input directory. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "config"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use assembled genomic DNA in a flat input directory. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "assembly-statistics",
                "doc": "Write a per-scaffold composition table while collecting assembly metrics.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "scaffold_composition"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "contig_break"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "cpu"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "augustus",
                "doc": "Use an installed plant species model and the longer AUGUSTUS training route on a compatible eukaryotic lineage.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "augustus"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "augustus_species"
                    },
                    "value": "arabidopsis"
                  },
                  {
                    "ref": {
                      "input": "augustus_parameters"
                    },
                    "value": "\"--genemodel=complete\""
                  },
                  {
                    "ref": {
                      "input": "long"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "evalue"
                    },
                    "value": 0.0001
                  },
                  {
                    "ref": {
                      "input": "limit"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "metaeuk",
                "doc": "Select BUSCO's MetaEuk route and give its two passes separate parameter strings.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "metaeuk"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "metaeuk_parameters"
                    },
                    "value": "\"-s=5.7\""
                  },
                  {
                    "ref": {
                      "input": "metaeuk_rerun_parameters"
                    },
                    "value": "\"-s=7.5\""
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "mapping",
                "doc": "Use the Miniprot route with a compatible eukaryotic genome lineage and skip assembly statistics.",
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
                      "class": "Directory",
                      "location": "plant_genome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "miniprot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_bbtools"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "geno"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Genomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Geno"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files",
              "batch-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/runtime-cases-02/cases.json",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/busco_tools/bbtools.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
            ]
          },
          {
            "key": "transcriptome",
            "label": "Assess assembled transcript DNA files in a batch with local reference data",
            "doc": "Use assembled transcript DNA in a flat input directory. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "config"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use assembled transcript DNA in a flat input directory. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "class": "Directory",
                      "location": "plant_transcriptome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "Write the summaries under results/plant_check, then archive selected intermediates. The parent must be writable.",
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
                      "class": "Directory",
                      "location": "plant_transcriptome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_check"
                  },
                  {
                    "ref": {
                      "input": "out_path"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tar"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "resume",
                "doc": "Resume compatible partial output in the existing plant_resume run directory.",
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
                      "class": "Directory",
                      "location": "plant_transcriptome_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "transcriptome"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_resume"
                  },
                  {
                    "ref": {
                      "input": "restart"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-transcriptome",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "trans"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Transcriptomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Tran"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Trans"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files",
              "batch-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "proteins",
            "label": "Assess amino acid sequences from an annotated gene set files in a batch with local reference data",
            "doc": "Use amino acid sequences from an annotated gene set in a flat input directory. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              },
              {
                "input": "config"
              },
              {
                "input": "out"
              },
              {
                "input": "out_path"
              },
              {
                "input": "cpu"
              },
              {
                "input": "datasets_version"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "force"
              },
              {
                "input": "restart"
              },
              {
                "input": "quiet"
              },
              {
                "input": "tar"
              },
              {
                "input": "augustus"
              },
              {
                "input": "augustus_species"
              },
              {
                "input": "augustus_parameters"
              },
              {
                "input": "long"
              },
              {
                "input": "metaeuk"
              },
              {
                "input": "metaeuk_parameters"
              },
              {
                "input": "metaeuk_rerun_parameters"
              },
              {
                "input": "miniprot"
              },
              {
                "input": "evalue"
              },
              {
                "input": "limit"
              },
              {
                "input": "skip_bbtools"
              },
              {
                "input": "contig_break"
              },
              {
                "input": "scaffold_composition"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "lineage"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use amino acid sequences from an annotated gene set in a flat input directory. Supply an unpacked, compatible lineage, with dataset.cfg and its resources visible in the container. Use --offline and --opt-out-run-stats for an assessment without external services. Inspect the specific short summary and the per-marker full_table.tsv.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "offline",
                "doc": "Use the prepared local resources and disable run-statistics reporting.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "download_path"
                    },
                    "value": "busco_downloads"
                  }
                ]
              },
              {
                "key": "replace",
                "doc": "Start over in the disposable plant_scratch run directory. BUSCO recursively removes existing contents.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "plant_scratch"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "configured",
                "doc": "Read a BUSCO INI and pass explicit protein input, lineage and mode. The named file supplies any additional settings.",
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
                      "class": "Directory",
                      "location": "plant_proteins_batch"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "lineage"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "lineages/eukaryota_odb12.2"
                    }
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings/assessment.ini"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-proteins",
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
                            "input": "mode"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteins"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Protein"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Prot"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "proteomes"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteome"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "Proteomes"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files",
              "batch-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "BUSCO console output includes progress, warnings and the completion summary. Read the run's files for marker calls.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Configuration, program or child-process failures may appear in the console streams and detailed run log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "summaries",
            "label": "Read complete, single-copy, duplicated, fragmented and missing markers",
            "doc": "Open run_<lineage>/short_summary.json or short_summary.txt. The run directory also receives short_summary.specific.<lineage>.<run>.json and .txt. In JSON, results.n_markers counts markers in the selected lineage cutoff table. Complete counts single-copy and duplicated marker groups. Each displayed percentage is calculated from the group count and n_markers and rounded to one decimal. One duplicated group can have several hit rows. Compare the input, lineage name and creation date before comparing runs. For a Miniprot genome result, internal_stop_codon_percent uses complete marker groups as its denominator. A duplicated group contributes once if any visited copy has an internal stop. When present, avg_identity is a rounded fraction from the alignments visited by this release. Inspection of a duplicated group stops at the first flagged copy, so later copies may be absent from that mean. Use the results object in short_summary.json for these additional values.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
            ]
          },
          {
            "key": "markers",
            "label": "Check individual marker calls",
            "doc": "Read run_<lineage>/full_table.tsv for each marker's status and any associated hits. Use missing_busco_list.tsv in the same directory to identify missing marker IDs. The summary denominator counts markers rather than input sequences, assembly bases or rows in the full table.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "run-files",
            "label": "Review the run log and conditional outputs",
            "doc": "With a simple run name, inspect <out_path>/<out>/logs/busco.log, the original FASTA and any supplied INI file. For a nested run name, the diagnostic log still uses that full <out_path>/<out>/logs path, even when the initial assessment directory is elsewhere. The run directory can also contain busco_sequences, predictor intermediates and conditional assembly statistics. Automatic selection may emit both generic and specific summaries. BUSCO checks existing output before validating the input file. Force can remove an old run even when the new input is missing.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "batch-table",
            "label": "Compare the files in a batch",
            "doc": "Open <out_path>/<out>/batch_summary.txt and each <input-basename> subdirectory. Inspect that input's marker table and short summary to explain its row. Check for failed inputs as well as numeric rows.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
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
      "id": "#from-config",
      "class": "CommandLineTool",
      "label": "Run an assessment defined in an INI file",
      "doc": "Use this form when the configuration supplies both in and mode. Choose a file or batch form to supply those values separately on the command line.",
      "baseCommand": [
        "taf-busco",
        "busco"
      ],
      "inputs": [
        {
          "id": "config",
          "label": "BUSCO configuration file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a BUSCO INI file before applying the supplied run options.\nValue: A readable file with a [busco_run] section and optional tool sections.\nIf omitted: A readable BUSCO_CONFIG_FILE selects the configuration. If unset or empty, the packaged program checks /usr/local/share/busco/config.ini. That file is absent in the fixed image, so built-in settings apply. A nonempty unreadable environment path also selects the built-in settings.\nConditions: Paths named inside the file must be visible in the container. A staged INI file does not stage those additional paths.\nExample: settings/assessment.ini",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "offline",
          "label": "Use local assessment data",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--offline"
          },
          "doc": "Purpose: Set offline resource lookup for this assessment.\nValue: A switch taking no argument.\nIf omitted: BUSCO uses the INI setting or its normal online resource lookup.\nConditions: The chosen lineage and any placement files must be available to the container. Anonymous reporting has a separate switch.\nExample: Enable --offline.",
          "taffish:cli": {
            "origin": "local",
            "long": "--offline"
          }
        },
        {
          "id": "opt_out",
          "label": "Opt out of run reporting",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--opt-out-run-stats"
          },
          "doc": "Purpose: Skip collection and posting of anonymous run statistics.\nValue: A switch taking no argument.\nIf omitted: The INI setting applies, with collection enabled by default.\nConditions: Combine with --offline for a disconnected assessment.\nExample: Enable --opt-out-run-stats.",
          "taffish:cli": {
            "origin": "local",
            "long": "--opt-out-run-stats"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress and the final status appear in the console capture. The assessment writes data into its configured run directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "BUSCO summaries and marker tables under the CWL work directory",
          "doc": "Collect the named reports for the ordinary single-level run location. Other output locations remain accessible through the run directory.",
          "outputBinding": {
            "glob": [
              "*/batch_summary.txt",
              "*/*/short_summary.*.json",
              "*/*/short_summary.*.txt",
              "*/*/run_*/full_table.tsv",
              "*/*/run_*/missing_busco_list.tsv",
              "*/short_summary.*.json",
              "*/short_summary.*.txt",
              "*/run_*/full_table.tsv",
              "*/run_*/missing_busco_list.tsv"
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
          "doc": "Progress and the final status appear in the console capture. The assessment writes data into its configured run directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Use the console and the run's logs/busco.log to identify invalid configuration, missing resources or tool failures."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Paths referenced inside the INI require direct access from the BUSCO container."
        ],
        "missingOutputs": [
          "Results written to other paths, other nesting depths, cache updates and intermediate files require direct inspection. Standard error remains in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py"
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
                "input": "config"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "single",
            "label": "Assess one sample from configuration",
            "doc": "Prepare an INI with [busco_run] in which in points to a readable protein FASTA, mode is proteins and lineage_dataset points to a prepared eukaryota_odb12.2 directory. Use paths visible from the container and a writable output parent. The input file type is determined by the path in the INI. Read each specific short summary and marker table; a directory input also creates batch_summary.txt.",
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
                "input": "offline"
              },
              {
                "input": "opt_out"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare an INI with [busco_run] in which in points to a readable protein FASTA, mode is proteins and lineage_dataset points to a prepared eukaryota_odb12.2 directory. Use paths visible from the container and a writable output parent. The input file type is determined by the path in the INI. Read each specific short summary and marker table; a directory input also creates batch_summary.txt.",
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
                      "location": "settings/single.ini"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "config"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/runtime-cases-02/cases.json"
            ]
          },
          {
            "key": "batch",
            "label": "Assess a configured batch",
            "doc": "Prepare an INI with [busco_run] in which in points to a flat directory of transcript FASTAs, mode is transcriptome and lineage_dataset points to a prepared eukaryota_odb12.2 directory. Use paths visible from the container and a writable output parent. The input file type is determined by the path in the INI. Read each specific short summary and marker table; a directory input also creates batch_summary.txt.",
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
                "input": "offline"
              },
              {
                "input": "opt_out"
              }
            ],
            "common": [
              {
                "input": "config"
              },
              {
                "input": "offline"
              },
              {
                "input": "opt_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare an INI with [busco_run] in which in points to a flat directory of transcript FASTAs, mode is transcriptome and lineage_dataset points to a prepared eukaryota_odb12.2 directory. Use paths visible from the container and a writable output parent. The input file type is determined by the path in the INI. Read each specific short summary and marker table; a directory input also creates batch_summary.txt.",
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
                      "location": "settings/batch.ini"
                    }
                  },
                  {
                    "ref": {
                      "input": "offline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opt_out"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-batch",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "config"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summaries",
              "markers",
              "run-files",
              "batch-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress and the final status appear in the console capture. The assessment writes data into its configured run directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Use the console and the run's logs/busco.log to identify invalid configuration, missing resources or tool failures.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py"
            ]
          },
          {
            "key": "summaries",
            "label": "Read complete, single-copy, duplicated, fragmented and missing markers",
            "doc": "Open run_<lineage>/short_summary.json or short_summary.txt. The run directory also receives short_summary.specific.<lineage>.<run>.json and .txt. In JSON, results.n_markers counts markers in the selected lineage cutoff table. Complete counts single-copy and duplicated marker groups. Each displayed percentage is calculated from the group count and n_markers and rounded to one decimal. One duplicated group can have several hit rows. Compare the input, lineage name and creation date before comparing runs. For a Miniprot genome result, internal_stop_codon_percent uses complete marker groups as its denominator. A duplicated group contributes once if any visited copy has an internal stop. When present, avg_identity is a rounded fraction from the alignments visited by this release. Inspection of a duplicated group stops at the first flagged copy, so later copies may be absent from that mean. Use the results object in short_summary.json for these additional values.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/busco_tools/hmmer.py"
            ]
          },
          {
            "key": "markers",
            "label": "Check individual marker calls",
            "doc": "Read run_<lineage>/full_table.tsv for each marker's status and any associated hits. Use missing_busco_list.tsv in the same directory to identify missing marker IDs. The summary denominator counts markers rather than input sequences, assembly bases or rows in the full table.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py"
            ]
          },
          {
            "key": "run-files",
            "label": "Review the run log and conditional outputs",
            "doc": "With a simple run name, inspect <out_path>/<out>/logs/busco.log, the original FASTA and any supplied INI file. For a nested run name, the diagnostic log still uses that full <out_path>/<out>/logs path, even when the initial assessment directory is elsewhere. The run directory can also contain busco_sequences, predictor intermediates and conditional assembly statistics. Automatic selection may emit both generic and specific summaries. BUSCO checks existing output before validating the input file. Force can remove an old run even when the new input is missing.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py"
            ]
          },
          {
            "key": "batch-table",
            "label": "Compare the files in a batch",
            "doc": "Open <out_path>/<out>/batch_summary.txt and each <input-basename> subdirectory. Inspect that input's marker table and short summary to explain its row. Check for failed inputs as well as numeric rows.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoRunner.py"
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
      "id": "#list-datasets",
      "class": "CommandLineTool",
      "label": "List the available BUSCO lineages",
      "doc": "Read the dataset list for one OrthoDB release. This query can access a server and update a local information cache.",
      "baseCommand": [
        "taf-busco",
        "busco"
      ],
      "inputs": [
        {
          "id": "config",
          "label": "BUSCO configuration file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a BUSCO INI file before applying the supplied run options.\nValue: A readable file with a [busco_run] section and optional tool sections.\nIf omitted: A readable BUSCO_CONFIG_FILE selects the configuration. If unset or empty, the packaged program checks /usr/local/share/busco/config.ini. That file is absent in the fixed image, so built-in settings apply. A nonempty unreadable environment path also selects the built-in settings.\nConditions: Paths named inside the file must be visible in the container. A staged INI file does not stage those additional paths.\nExample: settings/assessment.ini",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "download_path",
          "label": "Destination for resource files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--download_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the cache in which BUSCO maintains file_versions.tsv and downloaded data.\nValue: A writable directory path inside the container; BUSCO creates missing directories.\nIf omitted: The configured cache applies, with busco_downloads below the working directory as the built-in value.\nConditions: A simple relative path under the CWL work directory can be collected. A pre-existing external cache must be mounted for writing.\nExample: cache",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_path"
          }
        },
        {
          "id": "download_base_url",
          "label": "Dataset mirror base URL",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--download_base_url",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the version table and corresponding archived resources from a compatible mirror.\nValue: A base URL containing file_versions.tsv and resource category subdirectories.\nIf omitted: BUSCO uses its configured server or the built-in https://busco-data.ezlab.org/v5/data/ endpoint.\nConditions: Provide the option before --list-datasets. The version and archive checks still apply to local mirrors.\nExample: https://busco-data.ezlab.org/v5/data/",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_base_url"
          }
        },
        {
          "id": "list",
          "label": "Print the lineage list",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--list-datasets"
          },
          "doc": "Purpose: Select the listing action, which reads the release-specific information file.\nValue: A switch followed optionally by the dataset-list version.\nIf omitted: The program follows its other selected action or its ordinary assessment path.\nConditions: Place cache and mirror options before this immediately executed action. Check the returned text and cache for an actual list.\nExample: Enable --list-datasets.",
          "taffish:cli": {
            "origin": "local",
            "long": "--list-datasets"
          }
        },
        {
          "id": "release",
          "label": "Dataset-list version",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "odb10",
                "odb12",
                "odb12.2"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51
          },
          "doc": "Purpose: Select which OrthoDB release's lineage list to print.\nValue: One of odb10, odb12 or odb12.2 immediately after --list-datasets.\nIf omitted: The listing action reads the odb12.2 list.\nConditions: It runs while parsing arguments, so put cache, mirror and configuration options before it.\nExample: odb12.2"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the lineage list itself in capture.stdout. Check for dataset names and the selected release; logs can share this stream.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "cached_lists",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "*/information/lineages_list*.txt"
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
          "doc": "Read the lineage list itself in capture.stdout. Check for dataset names and the selected release; logs can share this stream."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "This action exits in a finally block. An exit status of zero can accompany an error or a missing list. Inspect the actual list and messages."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The fixed release source read a local resource table and fixture archives. The requested release and extracted files were checked."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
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
                "input": "config"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "list"
              },
              {
                "input": "release"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "current",
            "label": "Print the odb12.2 lineage list",
            "doc": "Use this query with no input FASTA or mode. The default odb12.2 list comes from the current lineages_list.txt resource. Read the lineage names printed to standard output.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "list"
              },
              {
                "input": "download_path"
              },
              {
                "input": "config"
              },
              {
                "input": "download_base_url"
              }
            ],
            "common": [
              {
                "input": "list"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use this query with no input FASTA or mode. The default odb12.2 list comes from the current lineages_list.txt resource. Read the lineage names printed to standard output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cache",
                "doc": "Store the downloaded information under cache using the specified BUSCO mirror.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "download_path"
                    },
                    "value": "cache"
                  },
                  {
                    "ref": {
                      "input": "download_base_url"
                    },
                    "value": "https://busco-data.ezlab.org/v5/data/"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-current",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "list"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "release"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "information"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/runtime-cases-02/cases.json"
            ]
          },
          {
            "key": "release",
            "label": "Print a specific release's lineage list",
            "doc": "Choose odb10, odb12 or odb12.2 after --list-datasets. Check the printed names and the matching cached list. The old odb12 and current odb12.2 have separate list files.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "list"
              },
              {
                "input": "release"
              },
              {
                "input": "download_path"
              },
              {
                "input": "config"
              },
              {
                "input": "download_base_url"
              }
            ],
            "common": [
              {
                "input": "list"
              },
              {
                "input": "release"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose odb10, odb12 or odb12.2 after --list-datasets. Check the printed names and the matching cached list. The old odb12 and current odb12.2 have separate list files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "release"
                    },
                    "value": "odb10"
                  }
                ]
              },
              {
                "key": "odb12",
                "doc": "Read the odb12 list explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "release"
                    },
                    "value": "odb12"
                  }
                ]
              },
              {
                "key": "current-explicit",
                "doc": "Select the dotted release name explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "release"
                    },
                    "value": "odb12.2"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-release",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "list"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "release"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "information"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the lineage list itself in capture.stdout. Check for dataset names and the selected release; logs can share this stream.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "This action exits in a finally block. An exit status of zero can accompany an error or a missing list. Inspect the actual list and messages.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          },
          {
            "key": "information",
            "label": "Inspect the cached list",
            "doc": "Look under <download_path>/information for the dated lineages_list text file, and at file_versions.tsv in the cache root. The lookup initialization in this release sets offline to false for listing and direct download. In an updated cache, the odb12.2 list is information/lineages_list.<date>.txt. The legacy lists are lineages_list_odb12.<date>.txt and lineages_list_odb10.<date>.txt. An unrecognized version can return status zero with a diagnostic and no lineage list.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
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
      "id": "#download-datasets",
      "class": "CommandLineTool",
      "label": "Download BUSCO resources",
      "doc": "Prepare named dataset resources or a documented collection in a writable cache before running assessments.",
      "baseCommand": [
        "taf-busco",
        "busco"
      ],
      "inputs": [
        {
          "id": "config",
          "label": "BUSCO configuration file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a BUSCO INI file before applying the supplied run options.\nValue: A readable file with a [busco_run] section and optional tool sections.\nIf omitted: A readable BUSCO_CONFIG_FILE selects the configuration. If unset or empty, the packaged program checks /usr/local/share/busco/config.ini. That file is absent in the fixed image, so built-in settings apply. A nonempty unreadable environment path also selects the built-in settings.\nConditions: Paths named inside the file must be visible in the container. A staged INI file does not stage those additional paths.\nExample: settings/assessment.ini",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "download_path",
          "label": "Destination for resource files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--download_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the cache in which BUSCO maintains file_versions.tsv and downloaded data.\nValue: A writable directory path inside the container; BUSCO creates missing directories.\nIf omitted: The configured cache applies, with busco_downloads below the working directory as the built-in value.\nConditions: A simple relative path under the CWL work directory can be collected. A pre-existing external cache must be mounted for writing.\nExample: cache",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_path"
          }
        },
        {
          "id": "download_base_url",
          "label": "Dataset mirror base URL",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--download_base_url",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the version table and corresponding archived resources from a compatible mirror.\nValue: A base URL containing file_versions.tsv and resource category subdirectories.\nIf omitted: BUSCO uses its configured server or the built-in https://busco-data.ezlab.org/v5/data/ endpoint.\nConditions: Provide the option before --list-datasets. The version and archive checks still apply to local mirrors.\nExample: https://busco-data.ezlab.org/v5/data/",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_base_url"
          }
        },
        {
          "id": "names",
          "label": "Dataset names or collection selectors",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--download",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Request one or more resources from the version table or expand a supported collection.\nValue: One or more exact resource names from file_versions.tsv, or a supported collection selector, each as a separate word.\nIf omitted: Without the download action BUSCO follows its normal command dispatch. This form needs at least one requested item.\nConditions: A collection may contain many datasets. Prepare adequate storage for the requested scope. The public action consults resource metadata even if --offline appears on the command line.\nExample: [\"eukaryota_odb12.2\", \"eukaryota_odb10\"]",
          "taffish:cli": {
            "origin": "local",
            "long": "--download"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress and recognition messages appear on the console. Verify the extracted cache members rather than relying on the process status.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "version_tables",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "*/file_versions.tsv"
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
          "doc": "Progress and recognition messages appear on the console. Verify the extracted cache members rather than relying on the process status."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "An unrecognized dataset name can produce an error message without a nonzero exit. On checksum failure BUSCO removes the corrupt download."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The action also accepts no dataset operands, which requests no specific resource. This form models one or more requested names."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The fixed release source read a local resource table and fixture archives. The requested release and extracted files were checked."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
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
                "input": "config"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "names"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "named",
            "label": "Prepare named datasets",
            "doc": "Choose resources from the release's dataset list. Supply a writable cache and inspect the extracted files.",
            "kind": "generation",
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
                "input": "download_path"
              },
              {
                "input": "config"
              },
              {
                "input": "download_base_url"
              }
            ],
            "common": [
              {
                "input": "names"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose resources from the release's dataset list. Supply a writable cache and inspect the extracted files.",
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
                    "value": [
                      "eukaryota_odb12.2"
                    ]
                  }
                ]
              },
              {
                "key": "two",
                "doc": "Place two named lineage releases into the same cache.",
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
                    "value": [
                      "eukaryota_odb12.2",
                      "eukaryota_odb10"
                    ]
                  },
                  {
                    "ref": {
                      "input": "download_path"
                    },
                    "value": "cache"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-named",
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
                      "op": "count",
                      "ref": {
                        "input": "names"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/runtime-cases-02/cases.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress and recognition messages appear on the console. Verify the extracted cache members rather than relying on the process status.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "An unrecognized dataset name can produce an error message without a nonzero exit. On checksum failure BUSCO removes the corrupt download.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          },
          {
            "key": "cache",
            "label": "Inspect downloaded resources and their identity",
            "doc": "Review <download_path>/file_versions.tsv and the extracted category tree. A lineage is normally under lineages/<dataset> with dataset.cfg and its other resources. Updated lineage data can leave a renamed .old directory. A log message alone does not establish that a requested dataset exists.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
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
      "id": "#download-collection",
      "class": "CommandLineTool",
      "label": "Download a BUSCO dataset collection",
      "doc": "Request one collection defined by BUSCO's download action and check the matching resources under the cache.",
      "baseCommand": [
        "taf-busco",
        "busco"
      ],
      "inputs": [
        {
          "id": "config",
          "label": "BUSCO configuration file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a BUSCO INI file before applying the supplied run options.\nValue: A readable file with a [busco_run] section and optional tool sections.\nIf omitted: A readable BUSCO_CONFIG_FILE selects the configuration. If unset or empty, the packaged program checks /usr/local/share/busco/config.ini. That file is absent in the fixed image, so built-in settings apply. A nonempty unreadable environment path also selects the built-in settings.\nConditions: Paths named inside the file must be visible in the container. A staged INI file does not stage those additional paths.\nExample: settings/assessment.ini",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "download_path",
          "label": "Destination for resource files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--download_path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the cache in which BUSCO maintains file_versions.tsv and downloaded data.\nValue: A writable directory path inside the container; BUSCO creates missing directories.\nIf omitted: The configured cache applies, with busco_downloads below the working directory as the built-in value.\nConditions: A simple relative path under the CWL work directory can be collected. A pre-existing external cache must be mounted for writing.\nExample: cache",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_path"
          }
        },
        {
          "id": "download_base_url",
          "label": "Dataset mirror base URL",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--download_base_url",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the version table and corresponding archived resources from a compatible mirror.\nValue: A base URL containing file_versions.tsv and resource category subdirectories.\nIf omitted: BUSCO uses its configured server or the built-in https://busco-data.ezlab.org/v5/data/ endpoint.\nConditions: Provide the option before --list-datasets. The version and archive checks still apply to local mirrors.\nExample: https://busco-data.ezlab.org/v5/data/",
          "taffish:cli": {
            "origin": "local",
            "long": "--download_base_url"
          }
        },
        {
          "id": "collection",
          "label": "Collection selector",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "all",
                "all_odb12",
                "prokaryota",
                "all_prokaryota_odb12",
                "eukaryota",
                "all_eukaryota_odb12",
                "virus",
                "all_odb10",
                "all_prokaryota_odb10",
                "all_eukaryota_odb10",
                "all_odb12.2",
                "all_prokaryota_odb12.2",
                "all_eukaryota_odb12.2"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--download"
          },
          "doc": "Purpose: Expand one supported selector using the names and domains in the server's version table.\nValue: The short all, eukaryota and prokaryota selectors select odb12.2. Their explicit _odb12.2 forms select the same release. Use the versioned selectors for legacy collections. The remaining domain selector uses the domain column of the resource table.\nIf omitted: This collection task requires a selector.\nConditions: The release matches resource names and domains in file_versions.tsv. all_odb12 and all_eukaryota_odb12 exclude odb12.2. The old all_prokaryota_odb12 selector also matches prokaryotic names containing odb12.2. To limit a download to particular datasets, enter their exact names in the named-resource form.\nExample: all_eukaryota_odb12.2",
          "taffish:cli": {
            "origin": "local",
            "long": "--download"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress and recognition messages appear on the console. Verify the extracted cache members rather than relying on the process status.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "version_tables",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "*/file_versions.tsv"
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
          "doc": "Progress and recognition messages appear on the console. Verify the extracted cache members rather than relying on the process status."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "An unrecognized dataset name can produce an error message without a nonzero exit. On checksum failure BUSCO removes the corrupt download."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The fixed release source read a local resource table and fixture archives. The requested release and extracted files were checked."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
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
                "input": "config"
              },
              {
                "input": "download_path"
              },
              {
                "input": "download_base_url"
              },
              {
                "input": "collection"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "collection",
            "label": "Prepare a collection of datasets",
            "doc": "Select a collection, provide adequate writable cache space and inspect file_versions.tsv and the expanded category tree.",
            "kind": "generation",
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
                "input": "download_path"
              },
              {
                "input": "config"
              },
              {
                "input": "download_base_url"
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
                "doc": "Download the current eukaryote collection into a writable cache and inspect its members.",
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
                    "value": "eukaryota"
                  }
                ]
              },
              {
                "key": "explicit-minor",
                "doc": "Request the eukaryote collection for odb12.2 by its full selector.",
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
                    "value": "all_eukaryota_odb12.2"
                  }
                ]
              },
              {
                "key": "legacy",
                "doc": "Request the legacy odb12 eukaryote collection and inspect the dataset.cfg in each extracted directory.",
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
                    "value": "all_eukaryota_odb12"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-collection",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "collection"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/runtime-cases-02/cases.json",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source-behaviour-01/cases.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress and recognition messages appear on the console. Verify the extracted cache members rather than relying on the process status.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "An unrecognized dataset name can produce an error message without a nonzero exit. On checksum failure BUSCO removes the corrupt download.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          },
          {
            "key": "cache",
            "label": "Inspect downloaded resources and their identity",
            "doc": "Review <download_path>/file_versions.tsv and the extracted category tree. A lineage is normally under lineages/<dataset> with dataset.cfg and its other resources. Updated lineage data can leave a renamed .old directory. A log message alone does not establish that a requested dataset exists.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoConfig.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoDownloadManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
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
      "id": "#plot",
      "class": "CommandLineTool",
      "label": "Plot previous BUSCO results",
      "doc": "Use completed BUSCO summary JSON files in an existing writable directory. Supply its path as seen by the container. The native program writes the PNGs in that directory.",
      "baseCommand": [
        "taf-busco",
        "busco"
      ],
      "inputs": [
        {
          "id": "config",
          "label": "BUSCO configuration file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a BUSCO INI file before applying the supplied run options.\nValue: A readable file with a [busco_run] section and optional tool sections.\nIf omitted: A readable BUSCO_CONFIG_FILE selects the configuration. If unset or empty, the packaged program checks /usr/local/share/busco/config.ini. That file is absent in the fixed image, so built-in settings apply. A nonempty unreadable environment path also selects the built-in settings.\nConditions: Paths named inside the file must be visible in the container. A staged INI file does not stage those additional paths.\nExample: settings/assessment.ini",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "summaries",
          "label": "Writable directory of BUSCO summary files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--plot",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the completed results to compare in one or more plots.\nValue: A path to a writable directory of compatible summary JSON files or a BUSCO batch root containing batch_summary.txt. For CWL, prepare the directory on a shared path mounted read-write at the same location in the container.\nIf omitted: A plot requires a directory.\nConditions: In a normal directory every immediate .json is tried. A batch root is recognized by batch_summary.txt; BUSCO reads short_summary*.json from immediate child directories other than logs. Multiple generic and specific summaries may produce multiple labels for one input.\nExample: /work/plot_runs",
          "taffish:cli": {
            "origin": "local",
            "long": "--plot"
          }
        },
        {
          "id": "percentages",
          "label": "Use percentage labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--plot_percentages"
          },
          "doc": "Purpose: Use the summary's percentage string in the annotation printed over each bar.\nValue: A switch taking no value.\nIf omitted: The annotation shows marker counts, unless the plot configuration already selects percentages.\nConditions: The four colored bar widths always come from the single-copy, duplicated, fragmented and missing percentages in the input JSON, in both modes.\nExample: Enable --plot_percentages.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plot_percentages"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read plot-loading messages here. The rendered plot is a PNG file and is never sent to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "figures",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Figures below the CWL work directory",
          "outputBinding": {
            "glob": [
              "*/busco_figure.png",
              "*/busco_figure_page_*.png"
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
          "doc": "Read plot-loading messages here. The rendered plot is a PNG file and is never sent to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Empty directories or unreadable summaries can yield no images. Malformed JSON can be skipped; a valid JSON object lacking required fields can raise an error."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "PNGs written on an externally shared path are retained there. The CWL glob collects files in an immediate subdirectory of the job. Standard error is in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoPlot.py"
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
                "input": "config"
              },
              {
                "input": "summaries"
              },
              {
                "input": "percentages"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "counts",
            "label": "Show counts over percentage bars",
            "doc": "Supply a directory of completed BUSCO short-summary JSON files. One valid summary produces one bar. Use the default plot settings to label the bars with numbers of marker groups. Mount this path read-write at the same location for the runner and container. Inspect the PNG and original per-sample JSON in that directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "summaries"
              },
              {
                "input": "config"
              }
            ],
            "common": [
              {
                "input": "summaries"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a directory of completed BUSCO short-summary JSON files. One valid summary produces one bar. Use the default plot settings to label the bars with numbers of marker groups. Mount this path read-write at the same location for the runner and container. Inspect the PNG and original per-sample JSON in that directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "summaries"
                    },
                    "value": "/work/plot_runs"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-counts",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "summaries"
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
                              "input": "percentages"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "percentages"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoPlot.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "figure"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoPlot.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/runtime-cases-02/cases.json"
            ]
          },
          {
            "key": "percentages",
            "label": "Show percentages over percentage bars",
            "doc": "Supply a directory of completed BUSCO short-summary JSON files. One valid summary produces one bar. Enable --plot_percentages to label each bar with the source summary's percentage string. Mount this path read-write at the same location for the runner and container. Inspect the PNG and original per-sample JSON in that directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "summaries"
              },
              {
                "input": "percentages"
              },
              {
                "input": "config"
              }
            ],
            "common": [
              {
                "input": "summaries"
              },
              {
                "input": "percentages"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a directory of completed BUSCO short-summary JSON files. One valid summary produces one bar. Enable --plot_percentages to label each bar with the source summary's percentage string. Mount this path read-write at the same location for the runner and container. Inspect the PNG and original per-sample JSON in that directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "summaries"
                    },
                    "value": "/work/plot_runs"
                  },
                  {
                    "ref": {
                      "input": "percentages"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-percentages",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "summaries"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "percentages"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoPlot.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "figure"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoPlot.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          },
          {
            "key": "batch",
            "label": "Plot summaries from a batch result directory",
            "doc": "Supply a completed batch root with batch_summary.txt and per-sample summary JSON in immediate child folders. Mount this path read-write at the same location for the runner and container. Inspect the PNG and original per-sample JSON in that directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "summaries"
              },
              {
                "input": "config"
              }
            ],
            "common": [
              {
                "input": "summaries"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a completed batch root with batch_summary.txt and per-sample summary JSON in immediate child folders. Mount this path read-write at the same location for the runner and container. Inspect the PNG and original per-sample JSON in that directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "summaries"
                    },
                    "value": "/work/completed_batch"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-batch",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "summaries"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoPlot.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
                  "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "figure"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoPlot.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read plot-loading messages here. The rendered plot is a PNG file and is never sent to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoPlot.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Empty directories or unreadable summaries can yield no images. Malformed JSON can be skipped; a valid JSON object lacking required fields can raise an error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoPlot.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
            ]
          },
          {
            "key": "figure",
            "label": "Read the stacked completeness plot",
            "doc": "Open busco_figure.png for up to ten summaries. More than ten yield busco_figure_page_1.png and further numbered pages. Each bar shows the four category percentages; inspect results.n_markers, counts and percentages in the original summary JSON for the denominator and exact values. Existing names can be overwritten and an old figure is not proof that this run created one.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/BuscoPlot.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/Actions.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/runtime-01/files/usr/local/lib/python3.12/site-packages/busco/ConfigManager.py",
              "../../../../../../logs/bio/tools/busco/6.1.0-r1/rev-1/source/upstream-01/files/src/busco/run_BUSCO.py"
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
