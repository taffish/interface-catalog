{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 1,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "partial",
  "taffish:entryBasis": "The tagged launcher starts DeepBGC 0.1.31. Of its five upstream subcommands, info and prepare have data forms, pipeline has a report-only form with detection and classification disabled, and download and train have read-only help queries. The project exposes no separate form for the executable programs it calls internally.",
  "taffish:app": {
    "repository": "https://github.com/taffish/deepbgc",
    "name": "deepbgc",
    "version": "0.1.31-r1",
    "command": "taf-deepbgc"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a DeepBGC task",
      "doc": "Read the TAFFISH package manual. Choose resource status to inspect local data; choose one of the three preparation forms by the files you want returned. Choose reports to export an annotated record set. The other queries display the selected manual or package identity.",
      "baseCommand": [
        "taf-deepbgc",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH package manual. Choose resource status to inspect local data; choose one of the three preparation forms by the files you want returned. Choose reports to export an annotated record set. The other queries display the selected manual or package identity.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Read stderr for wrapper or compiler diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the TAFFISH package manual. Choose resource status to inspect local data; choose one of the three preparation forms by the files you want returned. Choose reports to export an annotated record set. The other queries display the selected manual or package identity."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for wrapper or compiler diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release printed the requested help, package metadata or generated shell text."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#resource-status",
            "#prepare-gbk",
            "#prepare-table",
            "#prepare-both",
            "#reports",
            "#package-version",
            "#compile-preview",
            "#program-help",
            "#info-help",
            "#prepare-help",
            "#report-help",
            "#download-help",
            "#train-help"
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
            "label": "Choose a DeepBGC task",
            "doc": "Read the TAFFISH package manual. Choose resource status to inspect local data; choose one of the three preparation forms by the files you want returned. Choose reports to export an annotated record set. The other queries display the selected manual or package identity. Leave stdin unused.",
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
                "doc": "Read the TAFFISH package manual. Choose resource status to inspect local data; choose one of the three preparation forms by the files you want returned. Choose reports to export an annotated record set. The other queries display the selected manual or package identity. Leave stdin unused.",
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
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package manual. Choose resource status to inspect local data; choose one of the three preparation forms by the files you want returned. Choose reports to export an annotated record set. The other queries display the selected manual or package identity.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for wrapper or compiler diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Identify the installed package",
      "doc": "Read the TAFFISH package name, repository and complete packaging version on stdout. The launcher also accepts -v.",
      "baseCommand": [
        "taf-deepbgc",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH package name, repository and complete packaging version on stdout. The launcher also accepts -v.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Read stderr for wrapper or compiler diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the TAFFISH package name, repository and complete packaging version on stdout. The launcher also accepts -v."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for wrapper or compiler diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/version/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release printed the requested help, package metadata or generated shell text."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/version/stdout"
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
            "label": "Identify the installed package",
            "doc": "Read the TAFFISH package name, repository and complete packaging version on stdout. The launcher also accepts -v. Leave stdin unused.",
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
                "doc": "Read the TAFFISH package name, repository and complete packaging version on stdout. The launcher also accepts -v. Leave stdin unused.",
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
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package name, repository and complete packaging version on stdout. The launcher also accepts -v.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for wrapper or compiler diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#compile-preview",
      "class": "CommandLineTool",
      "label": "Preview the default launcher",
      "doc": "Read the shell generated by the release wrapper for its default invocation. This query uses no project data.",
      "baseCommand": [
        "taf-deepbgc",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the shell generated by the release wrapper for its default invocation. This query uses no project data.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Read stderr for wrapper or compiler diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the shell generated by the release wrapper for its default invocation. This query uses no project data."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for wrapper or compiler diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "The form previews the default invocation. The CLI also accepts arguments after --compile."
        ],
        "missingOutputs": [],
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/compile/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release printed the requested help, package metadata or generated shell text."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/compile/stdout"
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
            "label": "Preview the default launcher",
            "doc": "Read the shell generated by the release wrapper for its default invocation. This query uses no project data. Leave stdin unused.",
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
                "doc": "Read the shell generated by the release wrapper for its default invocation. This query uses no project data. Leave stdin unused.",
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
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the shell generated by the release wrapper for its default invocation. This query uses no project data.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for wrapper or compiler diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#program-help",
      "class": "CommandLineTool",
      "label": "Read the upstream command list",
      "doc": "Show the release's main command help on stdout. A bare invocation requires a subcommand and exits with status 2. For the package version, use the separate wrapper query.",
      "baseCommand": [
        "taf-deepbgc",
        "--",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Show the release's main command help on stdout. A bare invocation requires a subcommand and exits with status 2. For the package version, use the separate wrapper query.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Show the release's main command help on stdout. A bare invocation requires a subcommand and exits with status 2. For the package version, use the separate wrapper query."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/root-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release printed the requested help, package metadata or generated shell text."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/root-help/stdout"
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
            "label": "Read the upstream command list",
            "doc": "Show the release's main command help on stdout. A bare invocation requires a subcommand and exits with status 2. For the package version, use the separate wrapper query. Leave stdin unused.",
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
                "doc": "Show the release's main command help on stdout. A bare invocation requires a subcommand and exits with status 2. For the package version, use the separate wrapper query. Leave stdin unused.",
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
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/root-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Show the release's main command help on stdout. A bare invocation requires a subcommand and exits with status 2. For the package version, use the separate wrapper query.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/root-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/root-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#info-help",
      "class": "CommandLineTool",
      "label": "Read resource-status help",
      "doc": "Display the upstream help for inspecting local data. The actual status report is available through the resource-status form.",
      "baseCommand": [
        "taf-deepbgc",
        "deepbgc",
        "info",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Display the upstream help for inspecting local data. The actual status report is available through the resource-status form.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Display the upstream help for inspecting local data. The actual status report is available through the resource-status form."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/info-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release printed the requested help, package metadata or generated shell text."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/info-help/stdout"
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
            "label": "Read resource-status help",
            "doc": "Display the upstream help for inspecting local data. The actual status report is available through the resource-status form. Leave stdin unused.",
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
                "doc": "Display the upstream help for inspecting local data. The actual status report is available through the resource-status form. Leave stdin unused.",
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
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/info-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Display the upstream help for inspecting local data. The actual status report is available through the resource-status form.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/info-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/info-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#prepare-help",
      "class": "CommandLineTool",
      "label": "Read preparation help",
      "doc": "Display the upstream preparation manual. Use the full output option names in data jobs. The shortened --output in the manual's example is ambiguous in this release.",
      "baseCommand": [
        "taf-deepbgc",
        "deepbgc",
        "prepare",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Display the upstream preparation manual. Use the full output option names in data jobs. The shortened --output in the manual's example is ambiguous in this release.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Display the upstream preparation manual. Use the full output option names in data jobs. The shortened --output in the manual's example is ambiguous in this release."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release printed the requested help, package metadata or generated shell text."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout"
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
            "label": "Read preparation help",
            "doc": "Display the upstream preparation manual. Use the full output option names in data jobs. The shortened --output in the manual's example is ambiguous in this release. Leave stdin unused.",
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
                "doc": "Display the upstream preparation manual. Use the full output option names in data jobs. The shortened --output in the manual's example is ambiguous in this release. Leave stdin unused.",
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
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Display the upstream preparation manual. Use the full output option names in data jobs. The shortened --output in the manual's example is ambiguous in this release.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#report-help",
      "class": "CommandLineTool",
      "label": "Read pipeline help",
      "doc": "Display the upstream pipeline manual. The reports form exports records with prediction disabled. The published help calls Pfam CSV a sequence input, but the release sequence reader requires FASTA or GenBank, optionally gzipped.",
      "baseCommand": [
        "taf-deepbgc",
        "deepbgc",
        "pipeline",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Display the upstream pipeline manual. The reports form exports records with prediction disabled. The published help calls Pfam CSV a sequence input, but the release sequence reader requires FASTA or GenBank, optionally gzipped.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Display the upstream pipeline manual. The reports form exports records with prediction disabled. The published help calls Pfam CSV a sequence input, but the release sequence reader requires FASTA or GenBank, optionally gzipped."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/report-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release printed the requested help, package metadata or generated shell text."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/report-help/stdout"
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
            "label": "Read pipeline help",
            "doc": "Display the upstream pipeline manual. The reports form exports records with prediction disabled. The published help calls Pfam CSV a sequence input, but the release sequence reader requires FASTA or GenBank, optionally gzipped. Leave stdin unused.",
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
                "doc": "Display the upstream pipeline manual. The reports form exports records with prediction disabled. The published help calls Pfam CSV a sequence input, but the release sequence reader requires FASTA or GenBank, optionally gzipped. Leave stdin unused.",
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
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/report-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Display the upstream pipeline manual. The reports form exports records with prediction disabled. The published help calls Pfam CSV a sequence input, but the release sequence reader requires FASTA or GenBank, optionally gzipped.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/report-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/report-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#download-help",
      "class": "CommandLineTool",
      "label": "Read the resource command's help",
      "doc": "Display the release help for the separate resource command. This query takes no data and retrieves no files.",
      "baseCommand": [
        "taf-deepbgc",
        "deepbgc",
        "download",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Display the release help for the separate resource command. This query takes no data and retrieves no files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Display the release help for the separate resource command. This query takes no data and retrieves no files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/download-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release printed the requested help, package metadata or generated shell text."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/download-help/stdout"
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
            "label": "Read the resource command's help",
            "doc": "Display the release help for the separate resource command. This query takes no data and retrieves no files. Leave stdin unused.",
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
                "doc": "Display the release help for the separate resource command. This query takes no data and retrieves no files. Leave stdin unused.",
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
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/download-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Display the release help for the separate resource command. This query takes no data and retrieves no files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/download-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/download-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#train-help",
      "class": "CommandLineTool",
      "label": "Read the training command's help",
      "doc": "Display the upstream subcommand's help. This read-only query takes no samples and produces help text.",
      "baseCommand": [
        "taf-deepbgc",
        "deepbgc",
        "train",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Display the upstream subcommand's help. This read-only query takes no samples and produces help text.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Display the upstream subcommand's help. This read-only query takes no samples and produces help text."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The upstream release writes its banner to stderr. Usage is on stdout."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/train-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release printed the requested help, package metadata or generated shell text."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/train-help/stdout"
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
            "label": "Read the training command's help",
            "doc": "Display the upstream subcommand's help. This read-only query takes no samples and produces help text. Leave stdin unused.",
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
                "doc": "Display the upstream subcommand's help. This read-only query takes no samples and produces help text. Leave stdin unused.",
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
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/train-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Display the upstream subcommand's help. This read-only query takes no samples and produces help text.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/train-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The upstream release writes its banner to stderr. Usage is on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/train-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#resource-status",
      "class": "CommandLineTool",
      "label": "Inspect locally available resources",
      "doc": "Read the names listed under data files, detectors and classifiers. DEEPBGC_DOWNLOADS_DIR locates the resource root. The data release defaults to 0.1.0 and DEEPBGC_DATA_RELEASE_VERSION can select another directory. The program can exit 0 when directories or resources are missing.",
      "baseCommand": [
        "taf-deepbgc",
        "deepbgc",
        "info"
      ],
      "inputs": [
        {
          "id": "debug",
          "label": "Include debug messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--debug"
          },
          "doc": "Purpose: Request additional diagnostics from this subcommand.\nValue: A switch taking no argument.\nIf omitted: Keep the usual logging level.\nConditions: Read captured stderr for this subcommand's diagnostics.\nExample: Enable --debug to inspect the record selection or local resource lookup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "No ordinary status data is printed to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Read the resource inventory and any warnings on captured stderr.",
          "outputBinding": {
            "glob": "capture.stderr"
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
          "doc": "No ordinary status data is printed to stdout."
        },
        "stderr": {
          "role": "mixed",
          "doc": "Read the resource inventory and any warnings on captured stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/resource-status-01/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Three offline resource directory layouts were checked against the reported stderr and exit status."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/resource-status-01/result.json"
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
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "inspect",
            "label": "List the installed resources",
            "doc": "No sequence input is needed. Inspect captured stderr and read the actual lists and warnings.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "debug"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No sequence input is needed. Inspect captured stderr and read the actual lists and warnings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              },
              {
                "key": "diagnostics",
                "doc": "Request debug logging while checking the same resource location.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/resource-status-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/info-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "No ordinary status data is printed to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/resource-status-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/info-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the resource inventory and any warnings on captured stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/resource-status-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/status-01/info-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#prepare-gbk",
      "class": "CommandLineTool",
      "label": "Write annotated GenBank",
      "doc": "Write one GenBank file containing the selected records. Supply named files in order. Choose nucleotide or GenBank input, or enable the experimental protein FASTA mode.",
      "baseCommand": [
        "taf-deepbgc",
        "deepbgc",
        "prepare"
      ],
      "inputs": [
        {
          "id": "sequences",
          "label": "Sequence files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 80,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the sequence files in order. This command takes filenames and has no stdin mode.\nValue: A nonempty ordered list of files, one command argument per path. FASTA (.fa, .fna, .fasta) or GenBank (.gbk, .gb, .genbank, .gbff). A final .gz is accepted. In protein mode use a FASTA suffix. The .faa suffix is rejected.\nIf omitted: Supply at least one file.\nConditions: Compatible CDS and Pfam annotations in GenBank can be reused. For raw files, make the release-compatible Pfam files available to the container. Each protein FASTA file becomes one record.\nExample: Supply one.gbk followed by two.gbff.gz to process the two pre-annotated records."
        },
        {
          "id": "record_id",
          "label": "Keep one record by ID",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--limit-to-record",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Process only a matching sequence record.\nValue: One case-sensitive record ID. A protein FASTA uses its filename with the last extension removed.\nIf omitted: Read every record from every input file.\nConditions: A filter with no matches can succeed with empty or absent outputs. The CLI can repeat this option for additional IDs. This field binds one occurrence.\nExample: Use sheetB for the second GenBank record. For plate.fa.gz in protein mode use plate.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--limit-to-record"
          }
        },
        {
          "id": "protein",
          "label": "Treat FASTA entries as proteins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--protein"
          },
          "doc": "Purpose: Group all input protein entries from each FASTA file into one artificial record.\nValue: An experimental flag taking no argument.\nIf omitted: Read each input as nucleotide FASTA or GenBank.\nConditions: Accepts FASTA only. The FASTA headers supply the protein IDs. Raw entries need the release-compatible Pfam resources.\nExample: Enable --protein for protein.fa and plate.fa.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--protein"
          }
        },
        {
          "id": "short_contigs",
          "label": "Use gene finding for short contigs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--prodigal-meta-mode"
          },
          "doc": "Purpose: Request Prodigal meta mode when CDS features must be found in nucleotide input.\nValue: A switch taking no value.\nIf omitted: Use the release's standard annotation mode.\nConditions: Existing CDS annotations and the CDS already represented by protein input skip gene finding.\nExample: Enable --prodigal-meta-mode for anonymous.fna in the short-contig example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prodigal-meta-mode"
          }
        },
        {
          "id": "debug",
          "label": "Include debug messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--debug"
          },
          "doc": "Purpose: Request additional diagnostics from this subcommand.\nValue: A switch taking no argument.\nIf omitted: Keep the usual logging level.\nConditions: Read captured stderr for this subcommand's diagnostics.\nExample: Enable --debug to inspect the record selection or local resource lookup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "gbk",
          "label": "GenBank destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--output-gbk",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: GenBank sequence records with features. Count LOCUS lines for records. A zero-match selection leaves an empty GenBank file.\nValue: One nonempty destination path in a writable existing parent. Use a fresh job-relative filename.\nIf omitted: This output is required by the selected form. Choose another preparation form if you want a different output combination.\nConditions: Choose distinct fresh filenames. Temporary work uses the first GenBank destination when present, otherwise the TSV destination, with .tmp appended. It is removed on a successful run.\nExample: Use records.gbk for this output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-gbk"
          },
          "taffish:role": "output-path"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Find the processed records and annotations at the selected output paths.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "The banner, processing log and saved record count appear on stderr. A record count differs from the number of domain rows.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "record_file",
          "label": "GenBank destination",
          "type": "File",
          "doc": "GenBank sequence records with features. Count LOCUS lines for records. A zero-match selection leaves an empty GenBank file.",
          "outputBinding": {
            "glob": "$(inputs.gbk)"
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
          "doc": "Find the processed records and annotations at the selected output paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The banner, processing log and saved record count appear on stderr. A record count differs from the number of domain rows."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional record IDs can be supplied on the CLI by repeating --limit-to-record."
        ],
        "missingOutputs": [
          "Use new relative filenames under the job directory to collect the named files. A failed native run may leave temporary or partial files."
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Checked record IDs, domain rows and the files produced by this release on annotated input."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json"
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
                "input": "sequences"
              },
              {
                "input": "record_id"
              },
              {
                "input": "protein"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "debug"
              },
              {
                "input": "gbk"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "has-sequences",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sequences"
              },
              "min": 1
            },
            "doc": "Supply one or more sequence files. An empty array emits no sequence arguments.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "gbk-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "gbk"
              },
              "value": ""
            },
            "doc": "Enter a nonempty destination filename.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "records",
            "label": "Export annotated nucleotide records",
            "doc": "Use the two pre-annotated GenBank inputs, the second compressed. This example reuses their compatible features and requires no external annotation files. The records are sheetA and sheetB. Their features contain two domain annotations on sheetA and one on sheetB.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              },
              {
                "input": "debug"
              },
              {
                "input": "record_id"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "protein"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the two pre-annotated GenBank inputs, the second compressed. This example reuses their compatible features and requires no external annotation files. The records are sheetA and sheetB. Their features contain two domain annotations on sheetA and one on sheetB.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.gbk"
                      },
                      {
                        "class": "File",
                        "location": "two.gbff.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gbk"
                    },
                    "value": "records.gbk"
                  }
                ]
              },
              {
                "key": "one-id",
                "doc": "Keep only sheetB and inspect its single domain.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.gbk"
                      },
                      {
                        "class": "File",
                        "location": "two.gbff.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gbk"
                    },
                    "value": "records.gbk"
                  },
                  {
                    "ref": {
                      "input": "record_id"
                    },
                    "value": "sheetB"
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-records",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "protein"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "protein"
                      },
                      "value": false
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "record_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "short-dna",
            "label": "Prepare short nucleotide FASTA",
            "doc": "Provide the short nucleotide FASTA and compatible local Pfam data. Use meta mode when finding CDS in short contigs. This all-N example processes one record without detected domains. A requested TSV is absent.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "debug"
              },
              {
                "input": "record_id"
              },
              {
                "input": "protein"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              },
              {
                "input": "short_contigs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the short nucleotide FASTA and compatible local Pfam data. Use meta mode when finding CDS in short contigs. This all-N example processes one record without detected domains. A requested TSV is absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "anonymous.fna"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gbk"
                    },
                    "value": "records.gbk"
                  },
                  {
                    "ref": {
                      "input": "short_contigs"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-short-dna",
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
                              "input": "protein"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "protein"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "short_contigs"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "record_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "proteins",
            "label": "Prepare records from protein FASTA",
            "doc": "Provide the release-compatible Pfam files independently. The packaging fixture has one FASTA with one entry and one compressed FASTA with two. The output sequence IDs are protein and plate.fa.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              },
              {
                "input": "protein"
              },
              {
                "input": "debug"
              },
              {
                "input": "record_id"
              },
              {
                "input": "short_contigs"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              },
              {
                "input": "protein"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the release-compatible Pfam files independently. The packaging fixture has one FASTA with one entry and one compressed FASTA with two. The output sequence IDs are protein and plate.fa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "protein.fa"
                      },
                      {
                        "class": "File",
                        "location": "plate.fa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gbk"
                    },
                    "value": "records.gbk"
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "absent-id",
                "doc": "Filter by part1, a protein header in plate.fa.gz. Its record ID is plate.fa, so this selection returns zero records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plate.fa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gbk"
                    },
                    "value": "records.gbk"
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "record_id"
                    },
                    "value": "part1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-proteins",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "protein"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "record_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Find the processed records and annotations at the selected output paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The banner, processing log and saved record count appear on stderr. A record count differs from the number of domain rows.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "record_file",
            "label": "GenBank destination",
            "doc": "GenBank sequence records with features. Count LOCUS lines for records. A zero-match selection leaves an empty GenBank file.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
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
      "stderr": "capture.stderr",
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
      "id": "#prepare-table",
      "class": "CommandLineTool",
      "label": "Write the domain table",
      "doc": "Write a table when the selected records contain domain rows. Supply named files in order. Choose nucleotide or GenBank input, or enable the experimental protein FASTA mode.",
      "baseCommand": [
        "taf-deepbgc",
        "deepbgc",
        "prepare"
      ],
      "inputs": [
        {
          "id": "sequences",
          "label": "Sequence files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 80,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the sequence files in order. This command takes filenames and has no stdin mode.\nValue: A nonempty ordered list of files, one command argument per path. FASTA (.fa, .fna, .fasta) or GenBank (.gbk, .gb, .genbank, .gbff). A final .gz is accepted. In protein mode use a FASTA suffix. The .faa suffix is rejected.\nIf omitted: Supply at least one file.\nConditions: Compatible CDS and Pfam annotations in GenBank can be reused. For raw files, make the release-compatible Pfam files available to the container. Each protein FASTA file becomes one record.\nExample: Supply one.gbk followed by two.gbff.gz to process the two pre-annotated records."
        },
        {
          "id": "record_id",
          "label": "Keep one record by ID",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--limit-to-record",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Process only a matching sequence record.\nValue: One case-sensitive record ID. A protein FASTA uses its filename with the last extension removed.\nIf omitted: Read every record from every input file.\nConditions: A filter with no matches can succeed with empty or absent outputs. The CLI can repeat this option for additional IDs. This field binds one occurrence.\nExample: Use sheetB for the second GenBank record. For plate.fa.gz in protein mode use plate.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--limit-to-record"
          }
        },
        {
          "id": "protein",
          "label": "Treat FASTA entries as proteins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--protein"
          },
          "doc": "Purpose: Group all input protein entries from each FASTA file into one artificial record.\nValue: An experimental flag taking no argument.\nIf omitted: Read each input as nucleotide FASTA or GenBank.\nConditions: Accepts FASTA only. The FASTA headers supply the protein IDs. Raw entries need the release-compatible Pfam resources.\nExample: Enable --protein for protein.fa and plate.fa.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--protein"
          }
        },
        {
          "id": "short_contigs",
          "label": "Use gene finding for short contigs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--prodigal-meta-mode"
          },
          "doc": "Purpose: Request Prodigal meta mode when CDS features must be found in nucleotide input.\nValue: A switch taking no value.\nIf omitted: Use the release's standard annotation mode.\nConditions: Existing CDS annotations and the CDS already represented by protein input skip gene finding.\nExample: Enable --prodigal-meta-mode for anonymous.fna in the short-contig example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prodigal-meta-mode"
          }
        },
        {
          "id": "debug",
          "label": "Include debug messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--debug"
          },
          "doc": "Purpose: Request additional diagnostics from this subcommand.\nValue: A switch taking no argument.\nIf omitted: Keep the usual logging level.\nConditions: Read captured stderr for this subcommand's diagnostics.\nExample: Enable --debug to inspect the record selection or local resource lookup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "table",
          "label": "Domain-table destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 35,
            "prefix": "--output-tsv",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Tab-delimited domain annotations. Read sequence_id, protein_id and pfam_id. Several rows can describe one record or protein. The writer creates the TSV only after a record contributes a domain row. A successful run can return no table even after processing a sequence.\nValue: One nonempty destination path in a writable existing parent. Use a fresh job-relative filename.\nIf omitted: This output is required by the selected form. Choose another preparation form if you want a different output combination.\nConditions: Choose distinct fresh filenames. Temporary work uses the first GenBank destination when present, otherwise the TSV destination, with .tmp appended. It is removed on a successful run.\nExample: Use domains.tsv for this output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-tsv"
          },
          "taffish:role": "output-path"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Find the processed records and annotations at the selected output paths.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "The banner, processing log and saved record count appear on stderr. A record count differs from the number of domain rows.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "domain_file",
          "label": "Domain-table destination",
          "type": [
            "null",
            "File"
          ],
          "doc": "Tab-delimited domain annotations. Read sequence_id, protein_id and pfam_id. Several rows can describe one record or protein. The writer creates the TSV only after a record contributes a domain row. A successful run can return no table even after processing a sequence.",
          "outputBinding": {
            "glob": "$(inputs.table)"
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
          "doc": "Find the processed records and annotations at the selected output paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The banner, processing log and saved record count appear on stderr. A record count differs from the number of domain rows."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional record IDs can be supplied on the CLI by repeating --limit-to-record."
        ],
        "missingOutputs": [
          "Use new relative filenames under the job directory to collect the named files. A failed native run may leave temporary or partial files."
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Checked record IDs, domain rows and the files produced by this release on annotated input."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json"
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
                "input": "sequences"
              },
              {
                "input": "record_id"
              },
              {
                "input": "protein"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "debug"
              },
              {
                "input": "table"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "has-sequences",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sequences"
              },
              "min": 1
            },
            "doc": "Supply one or more sequence files. An empty array emits no sequence arguments.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "table-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "table"
              },
              "value": ""
            },
            "doc": "Enter a nonempty destination filename.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "records",
            "label": "Export annotated nucleotide records",
            "doc": "Use the two pre-annotated GenBank inputs, the second compressed. This example reuses their compatible features and requires no external annotation files. The records are sheetA and sheetB. Their features contain two domain annotations on sheetA and one on sheetB.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "table"
              },
              {
                "input": "debug"
              },
              {
                "input": "record_id"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "protein"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the two pre-annotated GenBank inputs, the second compressed. This example reuses their compatible features and requires no external annotation files. The records are sheetA and sheetB. Their features contain two domain annotations on sheetA and one on sheetB.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.gbk"
                      },
                      {
                        "class": "File",
                        "location": "two.gbff.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "domains.tsv"
                  }
                ]
              },
              {
                "key": "one-id",
                "doc": "Keep only sheetB and inspect its single domain.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.gbk"
                      },
                      {
                        "class": "File",
                        "location": "two.gbff.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "domains.tsv"
                  },
                  {
                    "ref": {
                      "input": "record_id"
                    },
                    "value": "sheetB"
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-records",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "protein"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "protein"
                      },
                      "value": false
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "domain_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "short-dna",
            "label": "Prepare short nucleotide FASTA",
            "doc": "Provide the short nucleotide FASTA and compatible local Pfam data. Use meta mode when finding CDS in short contigs. This all-N example processes one record without detected domains. A requested TSV is absent.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "table"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "debug"
              },
              {
                "input": "record_id"
              },
              {
                "input": "protein"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "table"
              },
              {
                "input": "short_contigs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the short nucleotide FASTA and compatible local Pfam data. Use meta mode when finding CDS in short contigs. This all-N example processes one record without detected domains. A requested TSV is absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "anonymous.fna"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "domains.tsv"
                  },
                  {
                    "ref": {
                      "input": "short_contigs"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-short-dna",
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
                              "input": "protein"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "protein"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "short_contigs"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "domain_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "proteins",
            "label": "Prepare records from protein FASTA",
            "doc": "Provide the release-compatible Pfam files independently. The packaging fixture has one FASTA with one entry and one compressed FASTA with two. The output sequence IDs are protein and plate.fa.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "table"
              },
              {
                "input": "protein"
              },
              {
                "input": "debug"
              },
              {
                "input": "record_id"
              },
              {
                "input": "short_contigs"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "table"
              },
              {
                "input": "protein"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the release-compatible Pfam files independently. The packaging fixture has one FASTA with one entry and one compressed FASTA with two. The output sequence IDs are protein and plate.fa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "protein.fa"
                      },
                      {
                        "class": "File",
                        "location": "plate.fa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "domains.tsv"
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "absent-id",
                "doc": "Filter by part1, a protein header in plate.fa.gz. Its record ID is plate.fa, so this selection returns zero records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plate.fa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "domains.tsv"
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "record_id"
                    },
                    "value": "part1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-proteins",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "protein"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "domain_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Find the processed records and annotations at the selected output paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The banner, processing log and saved record count appear on stderr. A record count differs from the number of domain rows.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "domain_file",
            "label": "Domain-table destination",
            "doc": "Tab-delimited domain annotations. Read sequence_id, protein_id and pfam_id. Several rows can describe one record or protein. The writer creates the TSV only after a record contributes a domain row. A successful run can return no table even after processing a sequence.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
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
      "stderr": "capture.stderr",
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
      "id": "#prepare-both",
      "class": "CommandLineTool",
      "label": "Write GenBank and its domain table",
      "doc": "Write GenBank for the selected records and a TSV if they have at least one domain row. Supply named files in order. Choose nucleotide or GenBank input, or enable the experimental protein FASTA mode.",
      "baseCommand": [
        "taf-deepbgc",
        "deepbgc",
        "prepare"
      ],
      "inputs": [
        {
          "id": "sequences",
          "label": "Sequence files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 80,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the sequence files in order. This command takes filenames and has no stdin mode.\nValue: A nonempty ordered list of files, one command argument per path. FASTA (.fa, .fna, .fasta) or GenBank (.gbk, .gb, .genbank, .gbff). A final .gz is accepted. In protein mode use a FASTA suffix. The .faa suffix is rejected.\nIf omitted: Supply at least one file.\nConditions: Compatible CDS and Pfam annotations in GenBank can be reused. For raw files, make the release-compatible Pfam files available to the container. Each protein FASTA file becomes one record.\nExample: Supply one.gbk followed by two.gbff.gz to process the two pre-annotated records."
        },
        {
          "id": "record_id",
          "label": "Keep one record by ID",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--limit-to-record",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Process only a matching sequence record.\nValue: One case-sensitive record ID. A protein FASTA uses its filename with the last extension removed.\nIf omitted: Read every record from every input file.\nConditions: A filter with no matches can succeed with empty or absent outputs. The CLI can repeat this option for additional IDs. This field binds one occurrence.\nExample: Use sheetB for the second GenBank record. For plate.fa.gz in protein mode use plate.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--limit-to-record"
          }
        },
        {
          "id": "protein",
          "label": "Treat FASTA entries as proteins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--protein"
          },
          "doc": "Purpose: Group all input protein entries from each FASTA file into one artificial record.\nValue: An experimental flag taking no argument.\nIf omitted: Read each input as nucleotide FASTA or GenBank.\nConditions: Accepts FASTA only. The FASTA headers supply the protein IDs. Raw entries need the release-compatible Pfam resources.\nExample: Enable --protein for protein.fa and plate.fa.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--protein"
          }
        },
        {
          "id": "short_contigs",
          "label": "Use gene finding for short contigs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--prodigal-meta-mode"
          },
          "doc": "Purpose: Request Prodigal meta mode when CDS features must be found in nucleotide input.\nValue: A switch taking no value.\nIf omitted: Use the release's standard annotation mode.\nConditions: Existing CDS annotations and the CDS already represented by protein input skip gene finding.\nExample: Enable --prodigal-meta-mode for anonymous.fna in the short-contig example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prodigal-meta-mode"
          }
        },
        {
          "id": "debug",
          "label": "Include debug messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--debug"
          },
          "doc": "Purpose: Request additional diagnostics from this subcommand.\nValue: A switch taking no argument.\nIf omitted: Keep the usual logging level.\nConditions: Read captured stderr for this subcommand's diagnostics.\nExample: Enable --debug to inspect the record selection or local resource lookup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "gbk",
          "label": "GenBank destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--output-gbk",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: GenBank sequence records with features. Count LOCUS lines for records. A zero-match selection leaves an empty GenBank file.\nValue: One nonempty destination path in a writable existing parent. Use a fresh job-relative filename.\nIf omitted: This output is required by the selected form. Choose another preparation form if you want a different output combination.\nConditions: Choose distinct fresh filenames. Temporary work uses the first GenBank destination when present, otherwise the TSV destination, with .tmp appended. It is removed on a successful run.\nExample: Use records.gbk for this output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-gbk"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "table",
          "label": "Domain-table destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 35,
            "prefix": "--output-tsv",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Tab-delimited domain annotations. Read sequence_id, protein_id and pfam_id. Several rows can describe one record or protein. The writer creates the TSV only after a record contributes a domain row. A successful run can return no table even after processing a sequence.\nValue: One nonempty destination path in a writable existing parent. Use a fresh job-relative filename.\nIf omitted: This output is required by the selected form. Choose another preparation form if you want a different output combination.\nConditions: Choose distinct fresh filenames. Temporary work uses the first GenBank destination when present, otherwise the TSV destination, with .tmp appended. It is removed on a successful run.\nExample: Use domains.tsv for this output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-tsv"
          },
          "taffish:role": "output-path"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Find the processed records and annotations at the selected output paths.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "The banner, processing log and saved record count appear on stderr. A record count differs from the number of domain rows.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "record_file",
          "label": "GenBank destination",
          "type": "File",
          "doc": "GenBank sequence records with features. Count LOCUS lines for records. A zero-match selection leaves an empty GenBank file.",
          "outputBinding": {
            "glob": "$(inputs.gbk)"
          }
        },
        {
          "id": "domain_file",
          "label": "Domain-table destination",
          "type": [
            "null",
            "File"
          ],
          "doc": "Tab-delimited domain annotations. Read sequence_id, protein_id and pfam_id. Several rows can describe one record or protein. The writer creates the TSV only after a record contributes a domain row. A successful run can return no table even after processing a sequence.",
          "outputBinding": {
            "glob": "$(inputs.table)"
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
          "doc": "Find the processed records and annotations at the selected output paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The banner, processing log and saved record count appear on stderr. A record count differs from the number of domain rows."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional record IDs can be supplied on the CLI by repeating --limit-to-record."
        ],
        "missingOutputs": [
          "Use new relative filenames under the job directory to collect the named files. A failed native run may leave temporary or partial files."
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Checked record IDs, domain rows and the files produced by this release on annotated input."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json"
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
                "input": "sequences"
              },
              {
                "input": "record_id"
              },
              {
                "input": "protein"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "debug"
              },
              {
                "input": "gbk"
              },
              {
                "input": "table"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "has-sequences",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sequences"
              },
              "min": 1
            },
            "doc": "Supply one or more sequence files. An empty array emits no sequence arguments.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "gbk-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "gbk"
              },
              "value": ""
            },
            "doc": "Enter a nonempty destination filename.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "table-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "table"
              },
              "value": ""
            },
            "doc": "Enter a nonempty destination filename.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "records",
            "label": "Export annotated nucleotide records",
            "doc": "Use the two pre-annotated GenBank inputs, the second compressed. This example reuses their compatible features and requires no external annotation files. The records are sheetA and sheetB. Their features contain two domain annotations on sheetA and one on sheetB.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              },
              {
                "input": "table"
              },
              {
                "input": "debug"
              },
              {
                "input": "record_id"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "protein"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              },
              {
                "input": "table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the two pre-annotated GenBank inputs, the second compressed. This example reuses their compatible features and requires no external annotation files. The records are sheetA and sheetB. Their features contain two domain annotations on sheetA and one on sheetB.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.gbk"
                      },
                      {
                        "class": "File",
                        "location": "two.gbff.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gbk"
                    },
                    "value": "records.gbk"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "domains.tsv"
                  }
                ]
              },
              {
                "key": "one-id",
                "doc": "Keep only sheetB and inspect its single domain.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.gbk"
                      },
                      {
                        "class": "File",
                        "location": "two.gbff.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gbk"
                    },
                    "value": "records.gbk"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "domains.tsv"
                  },
                  {
                    "ref": {
                      "input": "record_id"
                    },
                    "value": "sheetB"
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-records",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "protein"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "protein"
                      },
                      "value": false
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "record_file",
              "domain_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "short-dna",
            "label": "Prepare short nucleotide FASTA",
            "doc": "Provide the short nucleotide FASTA and compatible local Pfam data. Use meta mode when finding CDS in short contigs. This all-N example processes one record without detected domains. A requested TSV is absent.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              },
              {
                "input": "table"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "debug"
              },
              {
                "input": "record_id"
              },
              {
                "input": "protein"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              },
              {
                "input": "table"
              },
              {
                "input": "short_contigs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the short nucleotide FASTA and compatible local Pfam data. Use meta mode when finding CDS in short contigs. This all-N example processes one record without detected domains. A requested TSV is absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "anonymous.fna"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gbk"
                    },
                    "value": "records.gbk"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "domains.tsv"
                  },
                  {
                    "ref": {
                      "input": "short_contigs"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "mixed-records",
                "doc": "Process one short all-N record and one annotated GenBank record. GenBank retains both IDs. Only sheetB contributes a TSV row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "anonymous.fna"
                      },
                      {
                        "class": "File",
                        "location": "two.gbff.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gbk"
                    },
                    "value": "records.gbk"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "domains.tsv"
                  },
                  {
                    "ref": {
                      "input": "short_contigs"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-short-dna",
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
                              "input": "protein"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "protein"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "short_contigs"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "record_file",
              "domain_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "proteins",
            "label": "Prepare records from protein FASTA",
            "doc": "Provide the release-compatible Pfam files independently. The packaging fixture has one FASTA with one entry and one compressed FASTA with two. The output sequence IDs are protein and plate.fa.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              },
              {
                "input": "table"
              },
              {
                "input": "protein"
              },
              {
                "input": "debug"
              },
              {
                "input": "record_id"
              },
              {
                "input": "short_contigs"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "gbk"
              },
              {
                "input": "table"
              },
              {
                "input": "protein"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the release-compatible Pfam files independently. The packaging fixture has one FASTA with one entry and one compressed FASTA with two. The output sequence IDs are protein and plate.fa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "protein.fa"
                      },
                      {
                        "class": "File",
                        "location": "plate.fa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gbk"
                    },
                    "value": "records.gbk"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "domains.tsv"
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "absent-id",
                "doc": "Filter by part1, a protein header in plate.fa.gz. Its record ID is plate.fa, so this selection returns zero records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plate.fa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gbk"
                    },
                    "value": "records.gbk"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "domains.tsv"
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "record_id"
                    },
                    "value": "part1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-proteins",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "protein"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "record_file",
              "domain_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Find the processed records and annotations at the selected output paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The banner, processing log and saved record count appear on stderr. A record count differs from the number of domain rows.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "record_file",
            "label": "GenBank destination",
            "doc": "GenBank sequence records with features. Count LOCUS lines for records. A zero-match selection leaves an empty GenBank file.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
            ]
          },
          {
            "key": "domain_file",
            "label": "Domain-table destination",
            "doc": "Tab-delimited domain annotations. Read sequence_id, protein_id and pfam_id. Several rows can describe one record or protein. The writer creates the TSV only after a record contributes a domain row. A successful run can return no table even after processing a sequence.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/prepare-help/stdout",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/io-01/installed/command/prepare.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/table-01/result.json"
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
      "stderr": "capture.stderr",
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
      "id": "#reports",
      "class": "CommandLineTool",
      "label": "Export sequence reports",
      "doc": "Export the supplied records and their annotations with detection and classification disabled in the fixed command. Use a prepared GenBank to reuse compatible features, or provide the matching local Pfam files for raw sequence input. The job opens LOG.txt and writes a README under the output directory.",
      "baseCommand": [
        "taf-deepbgc",
        "deepbgc",
        "pipeline",
        "--no-detector",
        "--no-classifier"
      ],
      "inputs": [
        {
          "id": "sequences",
          "label": "Sequence files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 80,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the sequence files in order. This command takes filenames and has no stdin mode.\nValue: A nonempty ordered list of files, one command argument per path. FASTA (.fa, .fna, .fasta) or GenBank (.gbk, .gb, .genbank, .gbff). A final .gz is accepted. In protein mode use a FASTA suffix. The .faa suffix is rejected.\nIf omitted: Supply at least one file.\nConditions: Compatible CDS and Pfam annotations in GenBank can be reused. For raw files, make the release-compatible Pfam files available to the container. Each protein FASTA file becomes one record.\nExample: Supply one.gbk followed by two.gbff.gz to process the two pre-annotated records."
        },
        {
          "id": "record_id",
          "label": "Keep one record by ID",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--limit-to-record",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Process only a matching sequence record.\nValue: One case-sensitive record ID. A protein FASTA uses its filename with the last extension removed.\nIf omitted: Read every record from every input file.\nConditions: A filter with no matches can succeed with empty or absent outputs. The CLI can repeat this option for additional IDs. This field binds one occurrence.\nExample: Use sheetB for the second GenBank record. For plate.fa.gz in protein mode use plate.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--limit-to-record"
          }
        },
        {
          "id": "protein",
          "label": "Treat FASTA entries as proteins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--protein"
          },
          "doc": "Purpose: Group all input protein entries from each FASTA file into one artificial record.\nValue: An experimental flag taking no argument.\nIf omitted: Read each input as nucleotide FASTA or GenBank.\nConditions: Accepts FASTA only. The FASTA headers supply the protein IDs. Raw entries need the release-compatible Pfam resources.\nExample: Enable --protein for protein.fa and plate.fa.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--protein"
          }
        },
        {
          "id": "short_contigs",
          "label": "Use gene finding for short contigs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--prodigal-meta-mode"
          },
          "doc": "Purpose: Request Prodigal meta mode when CDS features must be found in nucleotide input.\nValue: A switch taking no value.\nIf omitted: Use the release's standard annotation mode.\nConditions: Existing CDS annotations and the CDS already represented by protein input skip gene finding.\nExample: Enable --prodigal-meta-mode for anonymous.fna in the short-contig example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prodigal-meta-mode"
          }
        },
        {
          "id": "debug",
          "label": "Include debug messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--debug"
          },
          "doc": "Purpose: Request additional diagnostics from this subcommand.\nValue: A switch taking no argument.\nIf omitted: Keep the usual logging level.\nConditions: Read captured stderr and the LOG.txt file in the report directory.\nExample: Enable --debug to inspect the record selection or local resource lookup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "folder",
          "label": "Report directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the destination for this report set.\nValue: One directory path. A fresh, writable direct child of the job directory allows all named file ports to collect their outputs.\nIf omitted: Use the first input basename with only its last extension removed. Thus plate.fa.gz gives plate.fa.\nConditions: The parent must already exist. Existing destinations can contain older files. Use a fresh directory for an unambiguous report.\nExample: Use export for export/export.full.gbk and export/export.antismash.json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "minimal",
          "label": "Write the minimal report set",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--minimal-output"
          },
          "doc": "Purpose: Request the smaller set of report writers.\nValue: A flag taking no argument.\nIf omitted: Enable the additional report writers. Some files depend on the actual features found.\nConditions: Minimal mode still writes the full GenBank, antiSMASH JSON, README.txt and LOG.txt, and creates a scratch directory.\nExample: Enable --minimal-output to keep those four named files for two prepared records.",
          "taffish:cli": {
            "origin": "local",
            "long": "--minimal-output"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The named report files contain the results.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Progress and warnings appear on stderr and in LOG.txt. Look at the actual files after success.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "genbank",
          "label": "Full GenBank",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The file in the new report folder ends in .full.gbk. Count sequence records here.",
          "outputBinding": {
            "glob": "*/*.full.gbk"
          }
        },
        {
          "id": "exchange",
          "label": "Record-level JSON",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The JSON records array preserves input IDs. A record can contain empty subregions and protoclusters arrays.",
          "outputBinding": {
            "glob": "*/*.antismash.json"
          }
        },
        {
          "id": "readme",
          "label": "Report inventory",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The README in the report folder describes the outputs and their expected locations.",
          "outputBinding": {
            "glob": "*/README.txt"
          }
        },
        {
          "id": "runlog",
          "label": "Run log",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read the retained run log with stderr to identify completed records and warnings.",
          "outputBinding": {
            "glob": "*/LOG.txt"
          }
        },
        {
          "id": "domains",
          "label": "Domain table",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The regular report can contain a table of existing domains. Records without domains add no row. When no record contributes a row, this table is absent.",
          "outputBinding": {
            "glob": "*/*.pfam.tsv"
          }
        },
        {
          "id": "clusterfile",
          "label": "Additional GenBank",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Regular output can contain this extra GenBank file. It can be empty when the supplied records have no cluster features.",
          "outputBinding": {
            "glob": "*/*.bgc.gbk"
          }
        },
        {
          "id": "additional_table",
          "label": "Additional table",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The regular writers can create a conditional table. The checked records without cluster features produced no such table.",
          "outputBinding": {
            "glob": "*/*.bgc.tsv"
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
          "doc": "The named report files contain the results."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and warnings appear on stderr and in LOG.txt. Look at the actual files after success."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form generates reports with both prediction stages disabled. Model settings, training and evaluation controls are outside its scope. The CLI accepts more than one record filter."
        ],
        "missingOutputs": [
          "File ports collect standard filenames under one fresh child directory. Retrieve deeper or external directories, scratch files and any additional native artifacts from the chosen destination."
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
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Checked record IDs, domain rows and the files produced by this release on annotated input."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json"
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
                "input": "sequences"
              },
              {
                "input": "record_id"
              },
              {
                "input": "protein"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "debug"
              },
              {
                "input": "folder"
              },
              {
                "input": "minimal"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "has-sequences",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sequences"
              },
              "min": 1
            },
            "doc": "Supply one or more sequence files. An empty array emits no sequence arguments.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "annotated",
            "label": "Export prepared GenBank records",
            "doc": "Supply one.gbk and two.gbff.gz. Write to a fresh directory. Read its record JSON and full GenBank. The regular report also carries the three domain rows in this fixture.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "folder"
              },
              {
                "input": "record_id"
              },
              {
                "input": "debug"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "protein"
              },
              {
                "input": "minimal"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "folder"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one.gbk and two.gbff.gz. Write to a fresh directory. Read its record JSON and full GenBank. The regular report also carries the three domain rows in this fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.gbk"
                      },
                      {
                        "class": "File",
                        "location": "two.gbff.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "folder"
                    },
                    "value": "export"
                  }
                ]
              },
              {
                "key": "brief",
                "doc": "Write only the minimal report for sheetB. Inspect its single JSON record and the four named files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.gbk"
                      },
                      {
                        "class": "File",
                        "location": "two.gbff.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "folder"
                    },
                    "value": "brief"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "record_id"
                    },
                    "value": "sheetB"
                  },
                  {
                    "ref": {
                      "input": "debug"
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
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "protein"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "protein"
                      },
                      "value": false
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "genbank",
              "exchange",
              "readme",
              "runlog",
              "domains",
              "clusterfile",
              "additional_table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          },
          {
            "key": "short-dna",
            "label": "Export a short nucleotide FASTA",
            "doc": "Use anonymous.fna and the release-compatible Pfam files. Choose meta mode to annotate the short record and minimal output to export it as GenBank and JSON under short.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "folder"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "minimal"
              },
              {
                "input": "record_id"
              },
              {
                "input": "debug"
              },
              {
                "input": "protein"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "folder"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "minimal"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use anonymous.fna and the release-compatible Pfam files. Choose meta mode to annotate the short record and minimal output to export it as GenBank and JSON under short.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "anonymous.fna"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "folder"
                    },
                    "value": "short"
                  },
                  {
                    "ref": {
                      "input": "short_contigs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "regular",
                "doc": "Write the regular report for the same zero-domain record. The GenBank and record-level JSON exist. The domain TSV is absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "anonymous.fna"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "folder"
                    },
                    "value": "regular"
                  },
                  {
                    "ref": {
                      "input": "short_contigs"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-short-dna",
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
                              "input": "protein"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "protein"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "short_contigs"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "genbank",
              "exchange",
              "readme",
              "runlog",
              "domains",
              "clusterfile",
              "additional_table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          },
          {
            "key": "protein-file",
            "label": "Export a grouped protein FASTA",
            "doc": "Supply the compressed protein FASTA and the compatible local Pfam files. The file groups two protein entries into the sequence plate.fa. With no output directory override, read plate.fa/plate.fa.full.gbk and its matching JSON.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "protein"
              },
              {
                "input": "minimal"
              },
              {
                "input": "record_id"
              },
              {
                "input": "debug"
              },
              {
                "input": "short_contigs"
              },
              {
                "input": "folder"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "protein"
              },
              {
                "input": "minimal"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the compressed protein FASTA and the compatible local Pfam files. The file groups two protein entries into the sequence plate.fa. With no output directory override, read plate.fa/plate.fa.full.gbk and its matching JSON.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plate.fa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-protein-file",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "protein"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
                  "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "genbank",
              "exchange",
              "readme",
              "runlog",
              "domains",
              "clusterfile",
              "additional_table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The named report files contain the results.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and warnings appear on stderr and in LOG.txt. Look at the actual files after success.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          },
          {
            "key": "genbank",
            "label": "Full GenBank",
            "doc": "The file in the new report folder ends in .full.gbk. Count sequence records here.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          },
          {
            "key": "exchange",
            "label": "Record-level JSON",
            "doc": "The JSON records array preserves input IDs. A record can contain empty subregions and protoclusters arrays.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          },
          {
            "key": "readme",
            "label": "Report inventory",
            "doc": "The README in the report folder describes the outputs and their expected locations.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          },
          {
            "key": "runlog",
            "label": "Run log",
            "doc": "Read the retained run log with stderr to identify completed records and warnings.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          },
          {
            "key": "domains",
            "label": "Domain table",
            "doc": "The regular report can contain a table of existing domains. Records without domains add no row. When no record contributes a row, this table is absent.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          },
          {
            "key": "clusterfile",
            "label": "Additional GenBank",
            "doc": "Regular output can contain this extra GenBank file. It can be empty when the supplied records have no cluster features.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
            ]
          },
          {
            "key": "additional_table",
            "label": "Additional table",
            "doc": "The regular writers can create a conditional table. The checked records without cluster features produced no such table.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/contract-01/installed/command/pipeline.py",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/file-io-01/result.json",
              "../../../../../../logs/bio/tools/deepbgc/0.1.31-r1/rev-1/fasta-02/result.json"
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
      "stderr": "capture.stderr",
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
